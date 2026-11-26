class AddSlugToDepartments < ActiveRecord::Migration[8.1]
  def change
    add_column :departments, :slug, :string
    add_index :departments, :slug, unique: true
  end
end
