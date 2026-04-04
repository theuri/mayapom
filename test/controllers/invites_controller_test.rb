require "test_helper"

class InvitesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @maya = users(:maya)
    @pom = users(:pom)
  end

  def sign_in_as(user)
    post signin_url, params: { username: user.username, email: user.email, password: "testpass" }
  end

  test "invite page lists other users" do
    sign_in_as(@maya)
    get new_invite_url
    assert_response :success
    assert_select ".user-label", @pom.username
  end

  test "invite page does not list current user" do
    sign_in_as(@maya)
    get new_invite_url
    assert_select ".user-label", { text: @maya.username, count: 0 }
  end

  test "can send invites to users" do
    sign_in_as(@maya)
    assert_difference "Invite.count", 1 do
      post invites_url, params: { user_ids: [ @pom.id ] }
    end
    assert_redirected_to chat_rooms_path
  end

  test "mailbox shows pending invites" do
    sign_in_as(@maya)
    get mailbox_url
    assert_response :success
    # maya has a pending invite from pom (from fixture)
    assert_select ".invite-text", /pom/
  end

  test "mailbox shows accept and decline buttons for pending invites" do
    sign_in_as(@maya)
    get mailbox_url
    assert_select ".btn-accept"
    assert_select ".btn-decline"
  end

  test "accepting invite creates chat room with both users" do
    sign_in_as(@maya)
    invite = invites(:pending_invite)
    assert_difference "ChatRoom.count", 1 do
      post accept_invite_url(invite)
    end
    room = ChatRoom.last
    assert_includes room.members, @maya
    assert_includes room.members, @pom
    assert_equal "accepted", invite.reload.status
  end

  test "declining invite notifies sender" do
    sign_in_as(@maya)
    invite = invites(:pending_invite)
    post decline_invite_url(invite)
    invite.reload
    assert_equal "declined", invite.status
    assert_equal false, invite.decline_read
  end

  test "sender sees decline notification in mailbox" do
    invite = invites(:pending_invite)
    invite.update!(status: "declined", decline_read: false)

    sign_in_as(@pom)
    get mailbox_url
    assert_select ".invite-text", /maya.*declined/i
  end

  test "marking decline as read removes it from mailbox" do
    invite = invites(:pending_invite)
    invite.update!(status: "declined", decline_read: false)

    sign_in_as(@pom)
    post read_invite_url(invite)
    assert invite.reload.decline_read
  end

  test "mailbox badge count reflects pending invites" do
    sign_in_as(@maya)
    get dashboard_url
    assert_select ".mailbox-badge", "1"
  end

  test "mailbox badge not shown when no unread items" do
    sign_in_as(@pom)
    # pom has no pending invites
    get dashboard_url
    assert_select ".mailbox-badge", count: 0
  end
end
