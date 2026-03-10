require "application_system_test_case"

class InterventionChatTest < ApplicationSystemTestCase
  setup do
    @team = create(:team)
    @intervention = create(:intervention, team: @team)

    @manager = create(:user, role: :manager)
    create(:membership, user: @manager, team: @team, role: :captain)

    @tenant_user    = create(:user, role: :tenant)
    @tenant_contact = create(:contact, :tenant, team: @team, user: @tenant_user)
    create(:contact_assignment, contact: @tenant_contact, assignable: @intervention.interventionable)
  end

  test "manager can post and see a message in general chat" do
    sign_in_as @manager
    visit intervention_path(@intervention)

    within "#new_message_form_#{@intervention.general_conversation.id}" do
      fill_in placeholder: "Write a message…", with: "Hello from manager"
      click_on "Send"
    end

    assert_text "Hello from manager"
  end

  test "tenant can post and see a message in general chat" do
    sign_in_as @tenant_user
    visit intervention_path(@intervention)

    within "#new_message_form_#{@intervention.general_conversation.id}" do
      fill_in placeholder: "Write a message…", with: "Hi manager"
      click_on "Send"
    end

    assert_text "Hi manager"
  end

  test "tenant does not see internal chat section" do
    sign_in_as @tenant_user
    visit intervention_path(@intervention)

    assert_no_text I18n.t("conversations.internal.title")
  end

  test "manager sees both chat sections" do
    sign_in_as @manager
    visit intervention_path(@intervention)

    assert_text I18n.t("conversations.general.title")
    assert_text I18n.t("conversations.internal.title")
  end
end
