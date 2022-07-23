# frozen_string_literal: true

class BoardSessionChannel < ApplicationCable::Channel
  def subscribed
    stream_from("board_session_channel_#{params[:board_session_id]}")
  end

  def unsubscribed; end
end
