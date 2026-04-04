require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  test "invite code page renders" do
    get signup_url
    assert_response :success
    assert_select "input[name='code']"
  end

  test "correct invite code redirects to registration" do
    post verify_invite_code_url, params: { code: "12376" }
    assert_redirected_to register_path
  end

  test "incorrect invite code shows error" do
    post verify_invite_code_url, params: { code: "wrong" }
    assert_response :unprocessable_entity
    assert_select ".error-message", "Incorrect code"
  end

  test "registration page requires verified invite code" do
    get register_url
    assert_redirected_to signup_path
  end

  test "registration page renders after invite code verified" do
    post verify_invite_code_url, params: { code: "12376" }
    get register_url
    assert_response :success
  end

  test "successful registration redirects to success page" do
    post verify_invite_code_url, params: { code: "12376" }
    post register_url, params: {
      user: { email: "new@example.com", username: "newuser", password: "secret", password_confirmation: "secret" }
    }
    assert_redirected_to signup_success_path
    assert User.find_by(username: "newuser")
  end

  test "mismatched passwords show error" do
    post verify_invite_code_url, params: { code: "12376" }
    post register_url, params: {
      user: { email: "new@example.com", username: "newuser", password: "secret", password_confirmation: "wrong" }
    }
    assert_response :unprocessable_entity
  end

  test "success page renders" do
    get signup_success_url
    assert_response :success
    assert_select "h1", "Yipee!"
  end
end
