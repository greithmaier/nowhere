# frozen_string_literal: true

class BoardSessionChannel < ApplicationCable::Channel
  def subscribed
    stream_from("board_session_channel_#{params[:board_session_id]}")
  end

  def unsubscribed; end

  def receive(data)
    board_session = BoardSession.find(params[:board_session_id])
    mesh = board_session.meshes.find_by(name: data['name'])
    mesh.update(x: data['x'], z: data['z'])

    ActionCable.server.broadcast(
      "board_session_channel_#{board_session.id}",
      { objects: board_session.meshes.all }
    )
  end
end
