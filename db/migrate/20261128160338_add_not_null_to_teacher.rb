class AddNotNullToTeacher < ActiveRecord::Migration[8.1]
  def change
    change_column_null :teachers, :name, false
    change_column_null :teachers, :specialization, false
    change_column_null :teachers, :email, false
    add_index :teachers, :email, unique: true
  end
end
