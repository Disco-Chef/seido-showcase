require "test_helper"
require "capybara/cuprite"

Capybara.register_driver(:cuprite) do |app|
  Capybara::Cuprite::Driver.new(app,
    window_size: [ 1400, 1400 ],
    headless: true,
    process_timeout: 30,
    timeout: 10,
    browser_options: {
      "no-sandbox": nil,
      "disable-dev-shm-usage": nil
    }
  )
end

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :cuprite

  private

  def sign_in_as(user, password: "password")
    visit new_user_session_path
    fill_in "Email", with: user.email
    fill_in "Password", with: password
    click_button "Sign in"
  end

  def sign_out
    within("nav") do
      all("[data-controller='dropdown'] button[data-action*='toggle']").last.click
      click_button "Sign out"
    end
  end
end
