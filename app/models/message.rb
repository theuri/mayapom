class Message < ApplicationRecord
  belongs_to :user
  belongs_to :chat_room

  validates :content, presence: true

  after_create_commit :broadcast_to_room

  private

  def broadcast_to_room
    broadcast_append_to chat_room, target: "messages",
      partial: "messages/message", locals: { message: self }
  end
end
