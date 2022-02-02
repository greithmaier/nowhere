class AddLabelToMeshes < ActiveRecord::Migration[6.1]
  def change
    add_column :meshes, :label, :string
  end
end
