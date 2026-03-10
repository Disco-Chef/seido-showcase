class EnableRowLevelSecurity < ActiveRecord::Migration[8.1]
  def up
    # Tables with a direct team_id column — simple policy
    %w[buildings contacts interventions memberships].each do |table|
      execute "ALTER TABLE #{table} ENABLE ROW LEVEL SECURITY"
      execute "ALTER TABLE #{table} FORCE ROW LEVEL SECURITY"
      execute <<~SQL
        CREATE POLICY tenant_isolation ON #{table}
          USING (
            current_setting('app.current_team_ids', true) = 'bypass'
            OR team_id = ANY(
              string_to_array(current_setting('app.current_team_ids', true), ',')::int[]
            )
          )
      SQL
    end

    # units: team comes through buildings
    execute "ALTER TABLE units ENABLE ROW LEVEL SECURITY"
    execute "ALTER TABLE units FORCE ROW LEVEL SECURITY"
    execute <<~SQL
      CREATE POLICY tenant_isolation ON units
        USING (
          current_setting('app.current_team_ids', true) = 'bypass'
          OR building_id IN (
            SELECT id FROM buildings
            WHERE team_id = ANY(
              string_to_array(current_setting('app.current_team_ids', true), ',')::int[]
            )
          )
        )
    SQL

    # contact_assignments: team comes through contacts
    execute "ALTER TABLE contact_assignments ENABLE ROW LEVEL SECURITY"
    execute "ALTER TABLE contact_assignments FORCE ROW LEVEL SECURITY"
    execute <<~SQL
      CREATE POLICY tenant_isolation ON contact_assignments
        USING (
          current_setting('app.current_team_ids', true) = 'bypass'
          OR contact_id IN (
            SELECT id FROM contacts
            WHERE team_id = ANY(
              string_to_array(current_setting('app.current_team_ids', true), ',')::int[]
            )
          )
        )
    SQL

    # intervention_assignments: team comes through interventions
    execute "ALTER TABLE intervention_assignments ENABLE ROW LEVEL SECURITY"
    execute "ALTER TABLE intervention_assignments FORCE ROW LEVEL SECURITY"
    execute <<~SQL
      CREATE POLICY tenant_isolation ON intervention_assignments
        USING (
          current_setting('app.current_team_ids', true) = 'bypass'
          OR intervention_id IN (
            SELECT id FROM interventions
            WHERE team_id = ANY(
              string_to_array(current_setting('app.current_team_ids', true), ',')::int[]
            )
          )
        )
    SQL

    # quotes: team comes through interventions
    execute "ALTER TABLE quotes ENABLE ROW LEVEL SECURITY"
    execute "ALTER TABLE quotes FORCE ROW LEVEL SECURITY"
    execute <<~SQL
      CREATE POLICY tenant_isolation ON quotes
        USING (
          current_setting('app.current_team_ids', true) = 'bypass'
          OR intervention_id IN (
            SELECT id FROM interventions
            WHERE team_id = ANY(
              string_to_array(current_setting('app.current_team_ids', true), ',')::int[]
            )
          )
        )
    SQL
  end

  def down
    %w[buildings contacts interventions memberships units
       contact_assignments intervention_assignments quotes].each do |table|
      execute "DROP POLICY IF EXISTS tenant_isolation ON #{table}"
      execute "ALTER TABLE #{table} NO FORCE ROW LEVEL SECURITY"
      execute "ALTER TABLE #{table} DISABLE ROW LEVEL SECURITY"
    end
  end
end
