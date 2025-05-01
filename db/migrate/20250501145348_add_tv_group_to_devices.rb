class AddTvGroupToDevices < ActiveRecord::Migration[7.2]
  def change
    add_column :devices, :tv_group_id, :string
  end
end
