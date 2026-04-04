class MessagesController < ApplicationController
  before_action :require_sign_in

  def create
    @chat_room = ChatRoom.find(params[:chat_room_id])
    unless @chat_room.members.include?(current_user)
      redirect_to chat_rooms_path and return
    end

    @message = @chat_room.messages.build(content: params[:message][:content], user: current_user)
    @message.save

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to chat_room_path(@chat_room) }
    end
  end
end
