class AddThreeDFigureIdToMesh < ActiveRecord::Migration[6.1]
  def change
    add_column :meshes, :three_d_figure_id, :integer
  end
end
