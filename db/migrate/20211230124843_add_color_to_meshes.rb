class AddColorToMeshes < ActiveRecord::Migration[6.1]
  def change
    add_column :meshes, :color, :integer
  end
end
