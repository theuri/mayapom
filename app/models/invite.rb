class Invite < ApplicationRecord
  belongs_to :sender, class_name: "User"
  belongs_to :recipient, class_name: "User"

  validates :status, inclusion: { in: %w[pending accepted declined] }
  validate :cannot_invite_self

  scope :pending, -> { where(status: "pending") }

  def accept!
    transaction do
      update!(status: "accepted")
      room = ChatRoom.create!(name: "#{sender.username} & #{recipient.username}")
      room.memberships.create!(user: sender)
      room.memberships.create!(user: recipient)
      room
    end
  end

  def decline!
    update!(status: "declined", decline_read: false)
  end

  def decline_notice?
    status == "declined" && !decline_read?
  end

  private

  def cannot_invite_self
    errors.add(:recipient, "can't invite yourself") if sender_id == recipient_id
  end
end
