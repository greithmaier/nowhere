class AddBoardSessionIdToMeshes < ActiveRecord::Migration[6.1]
  def change
    add_column :meshes, :board_session_id, :integer
  end
end
