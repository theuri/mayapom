require "test_helper"

class DashboardControllerTest < ActionDispatch::IntegrationTest
  test "dashboard requires sign in" do
    get dashboard_url
    assert_redirected_to signin_path
  end

  test "dashboard renders when signed in" do
    user = users(:maya)
    post signin_url, params: { username: user.username, email: user.email, password: "testpass" }
    get dashboard_url
    assert_response :success
    assert_select ".dashboard-title", "White Lilly App Hub"
  end

  test "dashboard shows ChatBat app icon" do
    user = users(:maya)
    post signin_url, params: { username: user.username, email: user.email, password: "testpass" }
    get dashboard_url
    assert_select ".app-name", "ChatBat"
  end

  test "dashboard shows mailbox icon" do
    user = users(:maya)
    post signin_url, params: { username: user.username, email: user.email, password: "testpass" }
    get dashboard_url
    assert_select ".mailbox-btn"
  end
end
