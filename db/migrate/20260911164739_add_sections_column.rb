class AddSectionsColumn < ActiveRecord::Migration[8.1]
  def change
    add_column :sections, :students_count, :integer, default: 0
  end
end
