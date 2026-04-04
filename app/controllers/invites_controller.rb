class InvitesController < ApplicationController
  before_action :require_sign_in

  def new
    @users = User.where.not(id: current_user.id).order(:username)
  end

  def create
    user_ids = params[:user_ids] || []
    user_ids.each do |uid|
      current_user.sent_invites.find_or_create_by!(recipient_id: uid, status: "pending")
    end
    redirect_to chat_rooms_path, notice: "Invites sent!"
  end

  def mailbox
    @items = current_user.mailbox_items
  end

  def accept
    invite = current_user.received_invites.find(params[:id])
    invite.accept!
    redirect_to mailbox_path
  end

  def decline
    invite = current_user.received_invites.find(params[:id])
    invite.decline!
    redirect_to mailbox_path
  end

  def mark_read
    invite = current_user.sent_invites.where(status: "declined").find(params[:id])
    invite.update!(decline_read: true)
    redirect_to mailbox_path
  end
end
