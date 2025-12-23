class AddForeignKeyToUsersSchools < ActiveRecord::Migration[7.2]
  def change
    add_foreign_key :users, :schools
  end
end

