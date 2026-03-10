class InterventionsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_intervention, only: [ :show, :edit, :update, :destroy, :transition ]
  before_action :authorize_intervention_create!, only: [ :new, :create ]

  def index
    @interventions = policy_scope(Intervention)
      .includes(:interventionable)
      .order(created_at: :desc)

    preload_unit_buildings(@interventions)
  end

  def show
    authorize @intervention

    @intervention_assignments = @intervention.intervention_assignments
      .includes(:contact)
      .order(created_at: :desc)
    @quotes = @intervention.quotes
      .includes(intervention_assignment: :contact)
      .order(created_at: :desc)

    unless current_user.portal_user?
      @team_contractors = Contact.where(team_id: @intervention.team_id)
        .contractors
        .order(:first_name, :last_name)
    end

    @general_conversation = @intervention.general_conversation
    @internal_conversation = policy(@intervention.internal_conversation).show? ? @intervention.internal_conversation : nil
  end

  def new
    @intervention = Intervention.new(
      interventionable_type: params[:interventionable_type],
      interventionable_id: params[:interventionable_id]
    )
    load_form_data
  end

  def edit
    authorize @intervention
    load_form_data
  end

  def create
    @intervention = Intervention.new(intervention_params)
    @intervention.reported_by = current_user
    @intervention.team = resolve_intervention_team

    if valid_interventionable? && @intervention.save
      redirect_to @intervention, notice: t("interventions.create.success")
    else
      load_form_data
      render :new, status: :unprocessable_entity
    end
  end

  def update
    authorize @intervention

    if @intervention.update(intervention_params)
      redirect_to @intervention, notice: t("interventions.update.success")
    else
      load_form_data
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @intervention
    @intervention.destroy
    redirect_to interventions_url, notice: t("interventions.destroy.success")
  end

  def transition
    authorize_transition!

    if @intervention.may_transition_to?(params[:status])
      @intervention.transition_to!(params[:status])
      redirect_to @intervention, notice: t("interventions.transition.success")
    else
      redirect_to @intervention, alert: t("interventions.transition.invalid")
    end
  end

  private

  def set_intervention
    @intervention = policy_scope(Intervention).find_by(id: params[:id])
    redirect_to root_path, alert: I18n.t("authorization.not_found") unless @intervention
  end

  def authorize_intervention_create!
    authorize Intervention.new, :create?
  end

  def authorize_transition!
    # transition?(to_status) needs the target status as an argument, which
    # Pundit's authorize helper can't pass — so we call the policy directly
    # and raise manually. skip_authorization satisfies verify_authorized.
    skip_authorization
    unless policy(@intervention).transition?(params[:status])
      raise Pundit::NotAuthorizedError.new(
        record: @intervention,
        policy: policy(@intervention),
        query: :transition?
      )
    end
  end

  def resolve_intervention_team
    type = intervention_params[:interventionable_type]
    id   = intervention_params[:interventionable_id]
    case type
    when "Building" then Building.find_by(id: id)&.team
    when "Unit"     then Unit.find_by(id: id)&.building&.team
    end
  end

  def preload_unit_buildings(interventions)
    units = interventions.select { |i| i.interventionable_type == "Unit" }.map(&:interventionable)
    ActiveRecord::Associations::Preloader.new(records: units, associations: :building).call if units.any?
  end

  def intervention_params
    params.require(:intervention).permit(
      :title, :description, :category, :urgency,
      :interventionable_type, :interventionable_id
    )
  end

  def load_form_data
    if current_user.portal_user?
      @buildings = Building.where(id: current_user.accessible_building_ids).order(:name)
      @units = Unit.where(id: current_user.accessible_unit_ids).includes(:building).order(:name)
    else
      @buildings = Building.where(team_id: current_user.team_ids).order(:name)
      @units = Unit.joins(:building).where(buildings: { team_id: current_user.team_ids }).includes(:building).order(:name)
    end
  end

  def valid_interventionable?
    type = intervention_params[:interventionable_type]
    id = intervention_params[:interventionable_id]

    return true unless type.present? && id.present?

    if current_user.portal_user?
      case type
      when "Building" then current_user.accessible_building_ids.include?(id.to_i)
      when "Unit"     then current_user.accessible_unit_ids.include?(id.to_i)
      else false
      end
    else
      case type
      when "Building" then Building.where(team_id: current_user.team_ids).exists?(id: id)
      when "Unit"     then Unit.joins(:building).where(buildings: { team_id: current_user.team_ids }).exists?(id: id)
      else false
      end
    end
  end
end
