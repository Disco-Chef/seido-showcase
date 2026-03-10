class InterventionPolicy < ApplicationPolicy
  def show?
    return true if admin?
    return manager_in_record_team? if user.manager?
    user.portal_user? && user.accessible_intervention_ids.include?(record.id)
  end

  def new?
    create?
  end

  def create?
    return true if admin?
    return true if user.manager?
    # Tenants and property owners can report issues; service providers cannot
    user.portal_user? && !user.service_provider?
  end

  def edit?
    update?
  end

  def update?
    return true if admin?
    manager_in_record_team?
  end

  def destroy?
    return true if admin?
    manager_in_record_team?
  end

  def transition?(to_status)
    return true if admin?
    return manager_in_record_team? if user.manager?
    return false unless user.portal_user? && user.accessible_intervention_ids.include?(record.id)

    case to_status
    when "closed_by_service_provider" then user.service_provider? && assigned_service_provider?
    when "closed_by_tenant"           then !user.service_provider?
    else                                   false
    end
  end

  class Scope < ApplicationPolicy::Scope
    def resolve
      if user.admin?
        scope.all
      elsif user.manager?
        scope.where(team_id: user.team_ids)
      elsif user.portal_user?
        scope.where(id: user.accessible_intervention_ids)
      else
        scope.none
      end
    end
  end

  private

  def assigned_service_provider?
    user.contact.present? &&
      record.intervention_assignments.exists?(contact: user.contact)
  end
end
