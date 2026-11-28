class AddNotNullToDepartments < ActiveRecord::Migration[8.1]
  def change
    change_column_null :departments, :name, false
    change_column_null :departments, :location, false
  end
end