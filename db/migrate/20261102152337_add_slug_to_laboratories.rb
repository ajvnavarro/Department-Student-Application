class AddSlugToLaboratories < ActiveRecord::Migration[8.1]
  def change
    add_column :laboratories, :slug, :string
    add_index :laboratories, :slug, unique: true
  end
end
