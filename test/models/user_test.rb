require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "assigns a chat color on create" do
    user = User.create!(email: "test@test.com", username: "testuser", password: "pass")
    assert_not_nil user.chat_color
    assert User::CHAT_COLORS.include?(user.chat_color)
  end

  test "unread invite count includes pending received invites" do
    maya = users(:maya)
    assert_equal 1, maya.unread_invite_count
  end

  test "unread invite count includes unread decline notifications" do
    pom = users(:pom)
    invites(:pending_invite).update!(status: "declined", decline_read: false)
    assert_equal 1, pom.unread_invite_count
  end
end
