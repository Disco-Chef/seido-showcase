class ApplicationPolicy
  attr_reader :user, :record

  def initialize(user, record)
    @user = user
    @record = record
  end

  def index?   = false
  def show?    = false
  def create?  = false
  def update?  = false
  def destroy? = false

  class Scope
    attr_reader :user, :scope

    def initialize(user, scope)
      @user = user
      @scope = scope
    end

    def resolve
      raise NotImplementedError, "#{self.class} must implement #resolve"
    end
  end

  private

  def admin?
    user.admin?
  end

  # Admin OR captain in the record's team
  def can_manage?
    admin? || (record_team && user.can_manage_in?(record_team))
  end

  # Any manager membership in the record's team (captain or member)
  def manager_in_record_team?
    user.manager? && record_team && user.member_of?(record_team)
  end

  # Override in subclasses when team is not directly on the record
  def record_team
    record.respond_to?(:team) ? record.team : nil
  end
end
