class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :name
     
      t.string :encrypted_password, null: false, default: ""
      t.string :role

      t.timestamps
    end
  end
end
