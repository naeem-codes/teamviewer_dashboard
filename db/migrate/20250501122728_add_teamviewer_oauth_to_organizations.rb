class AddTeamviewerOauthToOrganizations < ActiveRecord::Migration[7.2]
  def change
    add_column :organizations, :teamviewer_access_token,  :string
    add_column :organizations, :teamviewer_refresh_token, :string
    add_column :organizations, :teamviewer_expires_at,    :datetime
  end
end
