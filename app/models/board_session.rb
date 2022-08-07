# frozen_string_literal: true

class BoardSession < ApplicationRecord
  has_many :board_session_users
  has_many :users, through: :board_session_users
  has_many :meshes, dependent: :destroy

  def initialize_game_board!
    %w[Cube1 Cube2].each_with_index do |mesh_name, index|
      meshes.create(
        name: mesh_name,
        x: index.zero? ? -400 : 400,
        y: 50,
        z: index.zero? ? -400 : 400,
        three_d_figure: ThreeDFigure.find_by(name: 'Cube'),
        rot_x: 0,
        rot_y: 0,
        rot_z: 0,
        scaling_factor: 100,
        color: rand() * 10E6,
        label: mesh_name,
      )
    end
  end
end
