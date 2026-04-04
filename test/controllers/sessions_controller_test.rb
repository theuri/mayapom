require "test_helper"

class SessionsControllerTest < ActionDispatch::IntegrationTest
  test "sign in page renders" do
    get signin_url
    assert_response :success
  end

  test "sign in with valid credentials redirects to dashboard" do
    user = users(:maya)
    post signin_url, params: { username: user.username, email: user.email, password: "testpass" }
    assert_redirected_to dashboard_path
  end

  test "sign in with wrong password shows error" do
    user = users(:maya)
    post signin_url, params: { username: user.username, email: user.email, password: "wrong" }
    assert_response :unprocessable_entity
    assert_select ".error-message", /Invalid/
  end

  test "sign out clears session and redirects home" do
    user = users(:maya)
    post signin_url, params: { username: user.username, email: user.email, password: "testpass" }
    delete signout_url
    assert_redirected_to root_path
  end
end
