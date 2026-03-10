class NotifyInterventionParticipantsJob < ApplicationJob
  include Rails.application.routes.url_helpers

  queue_as :default

  def perform(message_id)
    message = ApplicationRecord.with_rls_bypass { Message.find_by(id: message_id) }
    return unless message

    conversation = message.conversation
    intervention = conversation.intervention

    participants(conversation, intervention).each do |user|
      next if user.id == message.author_id

      Turbo::StreamsChannel.broadcast_append_to(
        "user_#{user.id}_notifications",
        target: "flash",
        partial: "messages/notification",
        locals: {
          author_name: message.author.display_name,
          intervention_title: intervention.title,
          intervention_url: intervention_path(intervention)
        }
      )
    end
  end

  private

  def participants(conversation, intervention)
    users = Set.new

    ApplicationRecord.with_rls_bypass do
      # Managers of the team always participate
      intervention.team.memberships.includes(:user).each do |m|
        users << m.user if m.user.manager?
      end

      if conversation.general?
        # Assigned service providers
        intervention.intervention_assignments.includes(contact: :user).each do |ia|
          users << ia.contact.user if ia.contact.user_id?
        end

        # Tenants and owners assigned to the interventionable (building or unit)
        contact_assignments_for(intervention).each do |ca|
          users << ca.contact.user if ca.contact.user_id?
        end
      else
        # Internal conversation: owners only (managers already added above)
        contact_assignments_for(intervention).each do |ca|
          users << ca.contact.user if ca.contact.user_id? && ca.contact.owner?
        end
      end
    end

    users.to_a.compact
  end

  def contact_assignments_for(intervention)
    targets = [ intervention.interventionable ]
    targets << intervention.interventionable.building if intervention.interventionable.is_a?(Unit)
    ContactAssignment.where(assignable: targets).includes(contact: :user)
  end
end
