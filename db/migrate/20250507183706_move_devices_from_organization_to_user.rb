class MoveDevicesFromOrganizationToUser < ActiveRecord::Migration[7.2]
  def change
    remove_reference :devices, :organization, foreign_key: true, index: true
    add_reference    :devices, :user, null: false, foreign_key: true, index: true
  end
end
