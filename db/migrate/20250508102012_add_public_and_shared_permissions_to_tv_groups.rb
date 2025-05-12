class AddPublicAndSharedPermissionsToTvGroups < ActiveRecord::Migration[7.2]
  def change
    add_column :tv_groups, :public, :boolean, null: false, default: false
    add_column :tv_groups, :shared_permissions, :jsonb, null: false, default: []
  end
end
