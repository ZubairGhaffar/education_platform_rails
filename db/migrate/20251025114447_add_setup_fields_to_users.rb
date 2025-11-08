class AddSetupFieldsToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :setup_token, :string
    add_column :users, :token_sent_at, :datetime
    add_column :users, :avatar, :string
  end
end
