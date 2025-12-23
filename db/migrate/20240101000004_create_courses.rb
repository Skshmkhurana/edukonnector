class CreateCourses < ActiveRecord::Migration[7.2]
  def change
    create_table :courses do |t|
      t.string :name, null: false
      t.text :description, null: false
      t.references :school, null: false, foreign_key: true

      t.timestamps
    end

    # Note: school_id index is automatically created by t.references above
  end
end

