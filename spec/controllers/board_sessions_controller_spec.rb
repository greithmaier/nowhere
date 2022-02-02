# frozen_string_literal: true

require 'spec_helper'

describe BoardSessionsController do
  let(:user) { create(:user) }
  let(:board_session) { create(:board_session) }

  before do
    sign_in(user)
  end

  describe '#index' do
    it 'works' do
      get :index

      expect(response).to render_template(:index)
    end
  end

  describe '#show' do
    it 'renders board sessions' do
      expect( get :show, params: { id: board_session.id } ).to(
        render_template(:show)
      )
    end
  end

  describe '#create' do
    before { user.board_sessions << board_session }

    it 'creates board session for user and shows it' do
      board_session_count = user.board_sessions.count

      expect(post :create).to(redirect_to(
        board_session_path(user.board_sessions.last.id))
      )

      expect(user.board_sessions.count).to eq(board_session_count + 1)
    end
  end

  describe '#destroy' do
    it 'destroys session' do
      board_session_id = board_session.id

      delete :destroy, params: { id: board_session_id }

      expect(BoardSession.find_by(id: board_session_id)).to be nil
    end
  end
end
