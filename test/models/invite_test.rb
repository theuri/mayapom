require "test_helper"

class InviteTest < ActiveSupport::TestCase
  test "accept creates a chat room with both users" do
    invite = invites(:pending_invite)
    room = invite.accept!
    assert_equal "accepted", invite.reload.status
    assert_includes room.members, invite.sender
    assert_includes room.members, invite.recipient
  end

  test "decline sets status and decline_read to false" do
    invite = invites(:pending_invite)
    invite.decline!
    assert_equal "declined", invite.status
    assert_equal false, invite.decline_read
  end

  test "cannot invite yourself" do
    maya = users(:maya)
    invite = Invite.new(sender: maya, recipient: maya, status: "pending")
    assert_not invite.valid?
    assert_includes invite.errors[:recipient], "can't invite yourself"
  end
end
