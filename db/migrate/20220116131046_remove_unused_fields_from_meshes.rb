class RemoveUnusedFieldsFromMeshes < ActiveRecord::Migration[6.1]
  def up
    remove_column :meshes, :object_type
    remove_column :meshes, :width
    remove_column :meshes, :depth
    remove_column :meshes, :height
  end

  def down
    add_column :meshes, :object_type, :integer
    add_column :meshes, :width, :width
    add_column :meshes, :depth, :depth
    add_column :meshes, :height, :height
  end
end
