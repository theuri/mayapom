class ChatRoomsController < ApplicationController
  before_action :require_sign_in

  def index
    @chat_rooms = ChatRoom.for_user(current_user).order(:name)
  end

  def show
    @chat_room = ChatRoom.find(params[:id])
    unless @chat_room.members.include?(current_user)
      redirect_to chat_rooms_path and return
    end
    @messages = @chat_room.messages.includes(:user).order(:created_at)
    @message = Message.new
  end
end
