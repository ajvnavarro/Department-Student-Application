class AddNotNullToSubject < ActiveRecord::Migration[8.1]
  def change
    change_column_null :subjects, :name, false
  end
end
