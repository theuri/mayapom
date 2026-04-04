require "test_helper"

class ChatRoomsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @maya = users(:maya)
    @room = chat_rooms(:global)
    post signin_url, params: { username: @maya.username, email: @maya.email, password: "testpass" }
  end

  test "chat rooms index requires sign in" do
    delete signout_url
    get chat_rooms_url
    assert_redirected_to signin_path
  end

  test "chat rooms index lists user rooms" do
    get chat_rooms_url
    assert_response :success
    assert_select ".room-name", "Global Chat"
  end

  test "chat room show displays messages" do
    get chat_room_url(@room)
    assert_response :success
    assert_select ".message-content", "Hello everyone!"
  end

  test "chat room show displays message usernames" do
    get chat_room_url(@room)
    assert_select ".message-username", @maya.username
  end

  test "chat room show displays timestamps" do
    get chat_room_url(@room)
    assert_select ".message-time"
  end

  test "cannot view room user is not a member of" do
    other_room = ChatRoom.create!(name: "Secret Room")
    get chat_room_url(other_room)
    assert_redirected_to chat_rooms_path
  end

  test "chat room shows message input form" do
    get chat_room_url(@room)
    assert_select ".message-form"
    assert_select ".message-input"
    assert_select ".send-btn"
  end
end
