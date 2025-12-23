class CreateSchools < ActiveRecord::Migration[7.2]
  def change
    create_table :schools do |t|
      t.string :name, null: false
      t.text :address, null: false
      t.string :phone, null: false
      t.string :email, null: false

      t.timestamps
    end

    add_index :schools, :email, unique: true
  end
end

