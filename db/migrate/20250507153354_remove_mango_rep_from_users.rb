class RemoveMangoRepFromUsers < ActiveRecord::Migration[7.2]
  def change
    remove_column :users, :mango_rep, :boolean
  end
end
