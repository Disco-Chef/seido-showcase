module InterventionStatusMachine
  extend ActiveSupport::Concern

  class InvalidTransition < StandardError; end

  TRANSITIONS = {
    request:                      %i[approved rejected cancelled],
    approved:                     %i[request_quote scheduling cancelled],
    request_quote:                %i[scheduling cancelled],
    scheduling:                   %i[planned cancelled],
    planned:                      %i[closed_by_service_provider cancelled],
    closed_by_service_provider:   %i[closed_by_tenant cancelled],
    closed_by_tenant:             %i[closed_by_manager cancelled],
    rejected:                     [],
    closed_by_manager:            [],
    cancelled:                    []
  }.freeze

  TERMINAL_STATES = %i[rejected closed_by_manager cancelled].freeze

  def may_transition_to?(new_status)
    allowed_transitions.include?(new_status.to_sym)
  end

  def transition_to!(new_status)
    new_status = new_status.to_sym
    unless may_transition_to?(new_status)
      raise InvalidTransition,
        "Cannot transition from '#{status}' to '#{new_status}'"
    end
    update!(status: new_status)
  end

  def terminal?
    TERMINAL_STATES.include?(status.to_sym)
  end

  def allowed_transitions
    TRANSITIONS.fetch(status.to_sym, [])
  end
end
