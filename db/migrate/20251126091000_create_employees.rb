class CreateEmployees < ActiveRecord::Migration[8.0]
  def change
    create_table :employees do |t|
      t.string :name, null: false
      t.date :birth_date
      t.string :address
      t.string :phone

      t.timestamps
    end

    add_index :employees, :name
    add_index :employees, :birth_date
  end
end
