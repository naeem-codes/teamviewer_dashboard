class CreateDevices < ActiveRecord::Migration[7.2]
  def change
    create_table :devices do |t|
      t.string :name
      t.text :description
      t.string :teamviewer_account_id
      t.string :teamviewer_password
      t.string :teamviewer_device_id
      t.references :organization, null: false, foreign_key: true

      t.timestamps
    end
  end
end
