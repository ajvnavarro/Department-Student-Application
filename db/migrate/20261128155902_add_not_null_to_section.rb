class AddNotNullToSection < ActiveRecord::Migration[8.1]
  def change
    change_column_null :sections, :name, false
    change_column_null :sections, :room, false
  end
end
