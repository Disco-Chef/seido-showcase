class ApplicationController < ActionController::Base
  include Pundit::Authorization

  allow_browser versions: :modern

  around_action :with_rls_context
  before_action :configure_permitted_parameters, if: :devise_controller?

  after_action :verify_pundit_authorization, unless: :devise_controller?

  rescue_from Pundit::NotAuthorizedError, with: :handle_unauthorized

  private

  def with_rls_context
    rls_value = rls_team_ids_value
    ApplicationRecord.transaction do
      ApplicationRecord.connection.execute(
        ApplicationRecord.sanitize_sql([ "SET LOCAL app.current_team_ids = ?", rls_value ])
      )
      yield
    end
  end

  def rls_team_ids_value
    return "" unless user_signed_in?
    return "bypass" if current_user.admin?

    ids = current_user.team_ids.presence
    ids ? ids.join(",") : ""
  end

  def handle_unauthorized
    if turbo_frame_request?
      flash.now[:alert] = I18n.t("authorization.insufficient_permissions")
      render turbo_stream: [
        turbo_stream.replace("flash") { view_context.render(FlashComponent.new(flash: flash)) },
        turbo_stream.replace("modal", "<turbo-frame id=\"modal\"></turbo-frame>")
      ]
    else
      redirect_to root_path, alert: I18n.t("authorization.insufficient_permissions")
    end
  end

  def verify_pundit_authorization
    if action_name == "index"
      verify_policy_scoped
    else
      verify_authorized
    end
  end

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [ :first_name, :last_name, :telephone ])
    devise_parameter_sanitizer.permit(:account_update, keys: [ :first_name, :last_name, :telephone ])
  end
end
