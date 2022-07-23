# frozen_string_literal: true

class MeshesController < ApplicationController
  before_action :find_board_session, only: %i[scene update_or_create]

  def new
    @figures = ThreeDFigure.all
    @selected_figure = @figures.first
  end

  def scene
    render json: board_session_meshes
  end

  def update_or_create
    objects_json = meshes_params[:objects]
    return unless objects_json

    meshes = JSON.parse(objects_json)
    meshes.each { |mesh_hash| update_or_create_mesh(mesh_hash) }

    ActionCable.server.broadcast(
      "board_session_channel_#{@board_session.id}",
      board_session_meshes
    )
  end

  private

  def update_or_create_mesh(mesh_hash)
    mesh = @board_session.meshes.find_by(name: mesh_hash['name'])
    return mesh.update_mesh_details(mesh_hash) if mesh

    Mesh.create(mesh_hash.merge(board_session: @board_session))
  end
  
  def find_board_session
    @board_session = BoardSession.find(meshes_params[:board_session_id])
  end

  def meshes_params
    params.permit(:objects, :board_session_id)
  end

  def board_session_meshes
    { objects: @board_session.meshes.all }
  end
end
