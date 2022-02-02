# frozen_string_literal: true

class Mesh < ApplicationRecord
  belongs_to :board_session

  belongs_to :three_d_figure

  def update_mesh_details(mesh_hash)
    update(
      x: mesh_hash['x'].to_f,
      y: mesh_hash['y'].to_f,
      z: mesh_hash['z'].to_f,
      rot_x: mesh_hash['rot_x'].to_f,
      rot_y: mesh_hash['rot_y'].to_f,
      rot_z: mesh_hash['rot_z'].to_f,
      scaling_factor: mesh_hash['scaling_factor'].to_f,
      color: mesh_hash['color'].to_f,
      three_d_figure_id: mesh_hash['three_d_figure_id'],
      label: mesh_hash['label'].to_s
    )
  end
end
