# frozen_string_literal: true

require 'spec_helper'

describe User do
  describe '#destroy' do
    let(:user) { create(:user) }
    let(:board_session) { create(:board_session) }
    
    before do 
      user.board_sessions << board_session
    end

    context 'when user is last board_session user' do
      it 'removes board_session' do
        expect(BoardSession.count).to be 1

        user.destroy

        expect(BoardSession.count).to be 0
      end
    end

    context 'when user board_sessions still have other users' do
      before { board_session.users << create(:user) }

      it 'does nothing' do
        expect { user.destroy }.not_to(change { BoardSession.count })
      end
    end
  end
end
