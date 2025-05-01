class CreateTvGroups < ActiveRecord::Migration[7.2]
  def change
    create_table :tv_groups do |t|
      t.string :group_id
      t.string :name
      t.references :organization, null: false, foreign_key: true

      t.timestamps
    end
    add_index :tv_groups, [:organization_id, :group_id], unique: true
  end
end
