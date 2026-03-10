class Intervention < ApplicationRecord
  include InterventionStatusMachine

  InvalidTransition = InterventionStatusMachine::InvalidTransition

  belongs_to :team
  belongs_to :interventionable, polymorphic: true
  belongs_to :reported_by, class_name: "User"
  has_many :intervention_assignments, dependent: :destroy
  has_many :quotes, dependent: :destroy
  has_many :conversations, dependent: :destroy
  has_one :general_conversation, -> { where(conversation_type: :general) }, class_name: "Conversation"
  has_one :internal_conversation, -> { where(conversation_type: :internal) }, class_name: "Conversation"

  enum :category, {
    plumbing: 0,
    electrical: 1,
    heating: 2,
    locksmith: 3,
    painting: 4,
    cleaning: 5,
    gardening: 6,
    air_conditioning: 7,
    glazing: 8,
    roofing: 9,
    other: 10
  }

  enum :urgency, {
    low: 0,
    normal: 1,
    high: 2,
    urgent: 3
  }

  enum :status, {
    request: 0,
    rejected: 1,
    approved: 2,
    request_quote: 3,
    scheduling: 4,
    planned: 5,
    closed_by_service_provider: 7,
    closed_by_tenant: 8,
    closed_by_manager: 9,
    cancelled: 10
  }

  validates :title, presence: true
  validates :description, presence: true
  validates :category, presence: true
  validates :urgency, presence: true
  validates :interventionable_type, inclusion: { in: %w[Building Unit] }

  scope :for_team, ->(team) { where(team: team) }

  after_create :create_conversations

  private

  def create_conversations
    conversations.create!(conversation_type: :general)
    conversations.create!(conversation_type: :internal)
  end
end
