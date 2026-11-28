class AddNotNullToLaboratory < ActiveRecord::Migration[8.1]
  def change
    change_column_null :laboratories, :name, false
    change_column_null :laboratories, :location, false
  end
end