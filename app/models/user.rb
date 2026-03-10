class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable

  has_many :memberships, dependent: :destroy
  has_many :teams, through: :memberships
  has_many :buildings, through: :teams
  has_many :reported_interventions, class_name: "Intervention", foreign_key: :reported_by_id, dependent: :nullify
  has_many :units, through: :buildings
  has_one :contact, dependent: :nullify

  ROLES = %w[admin manager tenant service_provider].freeze

  validates :role, presence: true, inclusion: { in: ROLES }
  validates :first_name, :last_name, :telephone, presence: true

  # Role checks (user type — not team permissions)
  def admin?          = role == "admin"
  def manager?        = role == "manager"
  def tenant?         = role == "tenant"
  def service_provider? = role == "service_provider"

  def portal_user?
    !admin? && !manager? && contact.present?
  end

  # Accessible resource IDs are computed by Contact from ContactAssignment records.
  # Portal users (tenants, owners, contractors) only ever see what their Contact
  # is explicitly assigned to.
  def accessible_building_ids
    portal_user? ? contact.accessible_building_ids : []
  end

  def accessible_unit_ids
    portal_user? ? contact.accessible_unit_ids : []
  end

  def accessible_intervention_ids
    portal_user? ? contact.accessible_intervention_ids : []
  end

  # Team-scoped permission: captain or platform admin
  def can_manage_in?(team)
    admin? || memberships.find_by(team: team)&.captain?
  end

  def member_of?(team)
    team_ids.include?(team.id)
  end

  def role_in_team(team)
    memberships.find_by(team: team)&.role
  end

  def display_name
    "#{first_name} #{last_name}"
  end
end
