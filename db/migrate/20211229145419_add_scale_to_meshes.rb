class AddScaleToMeshes < ActiveRecord::Migration[6.1]
  def change
    add_column :meshes, :scaling_factor, :float, default: 1.0
  end
end
