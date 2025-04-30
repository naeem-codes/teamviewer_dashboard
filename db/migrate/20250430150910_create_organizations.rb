class CreateOrganizations < ActiveRecord::Migration[7.2]
  def change
    create_table :organizations do |t|
      t.string :name,          null: false
      t.string :contact_email, null: false
      t.string :tv_user_id
      t.string :tv_user_password

      t.timestamps
    end

    add_index :organizations, :contact_email, unique: true
  end
end
