class RemoveExtraFieldsFromUsers < ActiveRecord::Migration[8.0]
  def change
    # Remove extra fields that aren't required by assignment
    remove_column :users, :bio, :text
    remove_column :users, :interests, :text
    remove_column :users, :avatar_url, :string
    
    # Remove trackable fields (too advanced for student project)
    remove_column :users, :sign_in_count, :integer
    remove_column :users, :current_sign_in_at, :datetime
    remove_column :users, :last_sign_in_at, :datetime
    remove_column :users, :current_sign_in_ip, :string
    remove_column :users, :last_sign_in_ip, :string
  end
end
