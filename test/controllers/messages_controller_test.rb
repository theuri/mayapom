require "test_helper"

class MessagesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @maya = users(:maya)
    @room = chat_rooms(:global)
    post signin_url, params: { username: @maya.username, email: @maya.email, password: "testpass" }
  end

  test "can send a message to a chat room" do
    assert_difference "Message.count", 1 do
      post chat_room_messages_url(@room), params: { message: { content: "Test message!" } }
    end
  end

  test "message is associated with current user" do
    post chat_room_messages_url(@room), params: { message: { content: "My message" } }
    msg = Message.last
    assert_equal @maya, msg.user
    assert_equal "My message", msg.content
  end

  test "cannot send message to room user is not in" do
    other_room = ChatRoom.create!(name: "Secret")
    post chat_room_messages_url(other_room), params: { message: { content: "Sneaky" } }
    assert_redirected_to chat_rooms_path
  end

  test "empty message is not saved" do
    assert_no_difference "Message.count" do
      post chat_room_messages_url(@room), params: { message: { content: "" } }
    end
  end
end
