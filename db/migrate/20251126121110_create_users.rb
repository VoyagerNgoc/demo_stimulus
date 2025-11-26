class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :name, null: false
      t.date :birth_date
      t.string :address
      t.string :phone

      t.timestamps
    end

    add_index :users, :name
    add_index :users, :birth_date
  end
end


