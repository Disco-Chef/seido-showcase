require "test_helper"

# Tests that PostgreSQL RLS correctly isolates tenant data at the database level.
# These tests bypass Pundit entirely and query ActiveRecord directly with an
# explicit RLS context. They prove that the tenant_isolation policies work
# independently of application authorization logic.
#
# WHY SET LOCAL ROLE seido_app?
# PostgreSQL superusers bypass RLS unconditionally — FORCE ROW LEVEL SECURITY
# only covers table owners, not superusers. In development/test the DB user is
# typically a superuser, so we must SET LOCAL ROLE to the non-superuser
# `seido_app` role to make RLS policies fire.
class TenantIsolationTest < ActiveSupport::TestCase
  parallelize(workers: 1)

  # The seido_app role is a global PostgreSQL object — pg_dump does not include
  # roles in structure.sql, so db:test:prepare never creates it. We ensure it
  # exists and has the necessary grants here before each test.
  setup do
    conn = ActiveRecord::Base.connection
    db = conn.current_database
    conn.execute(<<~SQL)
      DO $$
      BEGIN
        IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'seido_app') THEN
          CREATE ROLE seido_app LOGIN;
        END IF;
      END
      $$
    SQL
    conn.execute("GRANT CONNECT ON DATABASE #{db} TO seido_app")
    conn.execute("GRANT USAGE ON SCHEMA public TO seido_app")
    conn.execute("GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO seido_app")
    conn.execute("GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO seido_app")
  end

  setup do
    @team_a = create(:team)
    @team_b = create(:team)
    @building_a = create(:building, team: @team_a)
    @building_b = create(:building, team: @team_b)
  end

  test "manager scoped to team_a cannot see team_b buildings" do
    with_rls_context(team_ids: [ @team_a.id ]) do
      assert Building.exists?(@building_a.id), "should see own team's building"
      assert_not Building.exists?(@building_b.id), "should not see other team's building"
    end
  end

  test "admin bypass sees all buildings" do
    with_rls_context(bypass: true) do
      assert Building.exists?(@building_a.id)
      assert Building.exists?(@building_b.id)
    end
  end

  test "empty team_ids sees no buildings" do
    with_rls_context(team_ids: []) do
      assert_not Building.exists?(@building_a.id)
      assert_not Building.exists?(@building_b.id)
    end
  end

  test "manager scoped to team_a cannot see team_b units" do
    unit_a = create(:unit, building: @building_a)
    unit_b = create(:unit, building: @building_b)

    with_rls_context(team_ids: [ @team_a.id ]) do
      assert Unit.exists?(unit_a.id)
      assert_not Unit.exists?(unit_b.id)
    end
  end

  test "manager scoped to team_a cannot see team_b interventions" do
    user = create(:user)
    intervention_a = create(:intervention, team: @team_a, interventionable: @building_a, reported_by: user)
    intervention_b = create(:intervention, team: @team_b, interventionable: @building_b, reported_by: user)

    with_rls_context(team_ids: [ @team_a.id ]) do
      assert Intervention.exists?(intervention_a.id)
      assert_not Intervention.exists?(intervention_b.id)
    end
  end

  test "user belonging to both teams sees buildings from both" do
    with_rls_context(team_ids: [ @team_a.id, @team_b.id ]) do
      assert Building.exists?(@building_a.id)
      assert Building.exists?(@building_b.id)
    end
  end

  private

  # Opens a savepoint (nested transaction) and sets the RLS session variables
  # within it. Switches to the seido_app non-superuser role so PostgreSQL
  # actually enforces the policies (superusers bypass RLS unconditionally).
  #
  # NOTE: SET LOCAL persists after RELEASE SAVEPOINT in PostgreSQL — it only
  # reverts on ROLLBACK TO SAVEPOINT. Put all assertions inside the block.
  def with_rls_context(team_ids: nil, bypass: false)
    value = bypass ? "bypass" : team_ids.join(",")

    ActiveRecord::Base.transaction(requires_new: true) do
      conn = ActiveRecord::Base.connection
      conn.execute(
        ActiveRecord::Base.sanitize_sql([ "SET LOCAL app.current_team_ids = ?", value ])
      )
      conn.execute("SET LOCAL ROLE seido_app") unless bypass
      yield
    end
  end
end
