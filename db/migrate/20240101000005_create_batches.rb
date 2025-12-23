class CreateBatches < ActiveRecord::Migration[7.2]
  def change
    create_table :batches do |t|
      t.string :name, null: false
      t.date :start_date, null: false
      t.date :end_date, null: false
      t.references :course, null: false, foreign_key: true

      t.timestamps
    end

    # Note: course_id index is automatically created by t.references above
    add_index :batches, :start_date
    add_index :batches, :end_date
  end
end

