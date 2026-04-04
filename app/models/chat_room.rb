class ChatRoom < ApplicationRecord
  has_many :memberships, dependent: :destroy
  has_many :members, through: :memberships, source: :user
  has_many :messages, dependent: :destroy

  validates :name, presence: true

  scope :for_user, ->(user) { joins(:memberships).where(memberships: { user_id: user.id }) }

  def self.global_room
    find_or_create_by!(global: true) { |room| room.name = "Global Chat" }
  end

  def display_name
    global? ? "Global Chat" : name
  end
end
