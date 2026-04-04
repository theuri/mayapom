class User < ApplicationRecord
  has_secure_password

  has_many :memberships, dependent: :destroy
  has_many :chat_rooms, through: :memberships
  has_many :messages, dependent: :destroy
  has_many :sent_invites, class_name: "Invite", foreign_key: :sender_id, dependent: :destroy
  has_many :received_invites, class_name: "Invite", foreign_key: :recipient_id, dependent: :destroy

  validates :email, presence: true, uniqueness: true
  validates :username, presence: true, uniqueness: true
  validates :password, length: { minimum: 4 }

  CHAT_COLORS = %w[#e74c3c #e67e22 #2ecc71 #3498db #9b59b6 #1abc9c #e84393 #00b894 #6c5ce7 #fd79a8].freeze

  before_create :assign_chat_color
  after_create :join_global_chat

  def unread_invite_count
    received_invites.where(status: "pending").count +
      sent_invites.where(status: "declined", decline_read: false).count
  end

  def mailbox_items
    incoming = received_invites.where(status: "pending").includes(:sender).order(created_at: :desc)
    declines = sent_invites.where(status: "declined", decline_read: false).includes(:recipient).order(created_at: :desc)
    (incoming + declines).sort_by(&:updated_at).reverse
  end

  private

  def assign_chat_color
    self.chat_color ||= CHAT_COLORS.sample
  end

  def join_global_chat
    global = ChatRoom.global_room
    memberships.find_or_create_by!(chat_room: global)
  end
end
