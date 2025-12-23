class CreateEnrollments < ActiveRecord::Migration[7.2]
  def change
    create_table :enrollments do |t|
      t.references :user, null: false, foreign_key: true
      t.references :batch, null: false, foreign_key: true
      t.string :status, null: false, default: 'pending'

      t.timestamps
    end

    add_index :enrollments, [:user_id, :batch_id], unique: true
    add_index :enrollments, :status
  end
end

