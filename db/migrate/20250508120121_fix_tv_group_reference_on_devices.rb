class FixTvGroupReferenceOnDevices < ActiveRecord::Migration[7.2]
  def change
    remove_column :devices, :tv_group_id, :string

    add_reference :devices,
                  :tv_group,
                  null: true,                 # optional association
                  foreign_key: true,          # FK constraint
                  type: :bigint,              # match tv_groups.id
                  index: true
  end
end
