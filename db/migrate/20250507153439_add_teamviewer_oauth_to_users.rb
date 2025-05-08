class AddTeamviewerOauthToUsers < ActiveRecord::Migration[7.2]
  def change
    add_column :users, :teamviewer_access_token, :string
    add_column :users, :teamviewer_refresh_token, :string
    add_column :users, :teamviewer_expires_at, :datetime
    add_column :users, :teamviewer_user_id, :string
    add_column :users, :teamviewer_user_password, :string
  end
end
