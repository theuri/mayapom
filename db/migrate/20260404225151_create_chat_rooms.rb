class CreateChatRooms < ActiveRecord::Migration[8.1]
  def change
    create_table :chat_rooms do |t|
      t.string :name
      t.boolean :global, default: false, null: false

      t.timestamps
    end
  end
end
