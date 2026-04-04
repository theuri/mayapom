class CreateInvites < ActiveRecord::Migration[8.1]
  def change
    create_table :invites do |t|
      t.references :sender, null: false, foreign_key: { to_table: :users }
      t.references :recipient, null: false, foreign_key: { to_table: :users }
      t.string :status, default: "pending", null: false
      t.boolean :decline_read, default: false, null: false

      t.timestamps
    end
  end
end
