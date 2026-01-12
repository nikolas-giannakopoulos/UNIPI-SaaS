class CreateConversations < ActiveRecord::Migration[8.0]
  def change
    create_table :conversations do |t|
      t.boolean :is_group, default: false, null: false
      t.string :name

      t.timestamps
    end

    add_index :conversations, :is_group
  end
end
