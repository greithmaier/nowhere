# frozen_string_literal: true

class BoardSessionsController < ApplicationController
  def index
    @board_sessions = current_user.board_sessions
  end

  def show
    @board_session = BoardSession.find(board_session_params[:id])
  end

  def destroy
    BoardSession.find(board_session_params[:id]).destroy

    redirect_to board_sessions_path
  end

  def create
    board_session = BoardSession.create(name: 'Demo Session')

    board_session.initialize_game_board!

    current_user.board_sessions << board_session

    redirect_to board_session_path(board_session.id)
  end

  private

  def board_session_params
    params.permit(:id)
  end
end
