class AddNotNullToStudents < ActiveRecord::Migration[8.1]
  def change
    change_column_null :students, :name, false
    change_column_null :students, :program, false
    change_column_null :students, :year_level, false
    add_check_constraint :students, "year_level BETWEEN 1 AND 5", name: "students_year_level_range"
  end
end
