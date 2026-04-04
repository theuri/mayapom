require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  test "homepage returns success" do
    get root_url
    assert_response :success
  end

  test "homepage contains quote" do
    get root_url
    assert_select ".quote", /unlock your full potential/
  end

  test "homepage has create account and sign in links" do
    get root_url
    assert_select "a[href='#{signup_path}']", "Create Account"
    assert_select "a[href='#{signin_path}']", "Sign In"
  end

  test "health check returns success" do
    get rails_health_check_url
    assert_response :success
  end
end
