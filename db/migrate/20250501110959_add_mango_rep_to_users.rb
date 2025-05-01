class AddMangoRepToUsers < ActiveRecord::Migration[7.2]
  def change
    add_column :users, :mango_rep, :boolean, null: false, default: false
  end
end
