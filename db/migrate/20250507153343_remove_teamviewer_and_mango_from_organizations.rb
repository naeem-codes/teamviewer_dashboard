class RemoveTeamviewerAndMangoFromOrganizations < ActiveRecord::Migration[7.2]
  def change
    remove_column :organizations, :teamviewer_access_token, :string
    remove_column :organizations, :teamviewer_refresh_token, :string
    remove_column :organizations, :teamviewer_expires_at, :datetime
    remove_column :organizations, :tv_user_id, :string
    remove_column :organizations, :tv_user_password, :string
  end
end
