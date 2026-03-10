class Contact < ApplicationRecord
  belongs_to :team
  belongs_to :user, optional: true
  has_many :contact_assignments, dependent: :destroy
  has_many :intervention_assignments, dependent: :destroy
  has_many :buildings, through: :contact_assignments, source: :assignable, source_type: "Building"
  has_many :units, through: :contact_assignments, source: :assignable, source_type: "Unit"

  enum :category, {
    contractor: 0,
    tenant: 1,
    supplier: 2,
    owner: 3,
    other: 4
  }

  enum :specialty, {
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
  }, prefix: true

  validates :first_name, presence: true
  validates :last_name, presence: true
  validates :category, presence: true
  validates :phone, format: { with: /\A\+?[\d\s\-().]+\z/ }, allow_blank: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
  validates :email, uniqueness: { scope: :team_id }, allow_blank: true
  validates :specialty, presence: true, if: :contractor?

  scope :contractors, -> { where(category: :contractor) }
  scope :tenants, -> { where(category: :tenant) }
  scope :with_user, -> { where.not(user_id: nil) }

  def full_name = "#{first_name} #{last_name}"
  def has_portal_access? = user_id.present?

  # Buildings this contact can access: directly assigned buildings,
  # plus the parent building of any assigned units.
  def accessible_building_ids
    direct = contact_assignments.for_buildings.pluck(:assignable_id)
    via_units = Unit.where(id: contact_assignments.for_units.select(:assignable_id)).pluck(:building_id)
    (direct + via_units).uniq
  end

  def accessible_unit_ids
    contact_assignments.for_units.pluck(:assignable_id)
  end

  # Contractors see interventions they are explicitly assigned to.
  # Tenants and owners see interventions on their buildings/units.
  def accessible_intervention_ids
    if contractor?
      intervention_assignments.pluck(:intervention_id)
    else
      building_ids = accessible_building_ids
      unit_ids = accessible_unit_ids

      Intervention.where(
        "(interventionable_type = 'Building' AND interventionable_id IN (?)) OR " \
        "(interventionable_type = 'Unit' AND interventionable_id IN (?))",
        building_ids.presence || [ 0 ],
        unit_ids.presence || [ 0 ]
      ).pluck(:id)
    end
  end
end
