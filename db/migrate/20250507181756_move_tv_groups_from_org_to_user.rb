class MoveTvGroupsFromOrgToUser < ActiveRecord::Migration[7.2]
  def change
    remove_reference :tv_groups, :organization, foreign_key: true, index: true
    add_reference    :tv_groups, :user,         null: false, foreign_key: true, index: true
  end
end
