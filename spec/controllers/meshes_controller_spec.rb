# frozen_string_literal: true

require 'spec_helper'

describe MeshesController do
  let(:user) { create(:user) }
  let(:board_session) { create(:board_session) }
  let(:horsey) { create(:three_d_figure, name: 'Pferdchen') }
  let(:mesh_params) do
    {
      board_session_id: board_session.id,
      objects: [{ name: 'test', x: 1.337, three_d_figure_id: horsey.id }].to_json
    }
  end

  before do 
    user.board_sessions << board_session
    sign_in(user)
  end
  
  describe '#scene' do
    it 'returns json with board meshes' do
      get :scene, params: { board_session_id: board_session.id }

      reponse_json = { objects: [] }.to_json

      expect(response.body).to eq(reponse_json)
    end
  end

  describe '#new' do
    it 'works' do
      get :new, xhr: true

      expect(response).to render_template(:new)
    end
  end

  describe '#update_or_create' do
    context 'for existing meshes' do  
      let!(:mesh) { create(:mesh, name: 'test', x: 100, board_session: board_session) }

      it 'updates mesh attributes and attaches 3d figure' do
        expect(mesh.three_d_figure).not_to eq horsey

        post :update_or_create, params: mesh_params

        expect(mesh.reload.x).to eq 1.337
        expect(mesh.three_d_figure).to eq horsey
      end
    end

    context 'for no existing meshes' do
      it 'creates new mesh' do
        expect { post :update_or_create, params: mesh_params }.to(
          change { board_session.meshes.count }.by(1)
        )

        expect(Mesh.last.three_d_figure).to eq horsey
      end
    end

    it 'broadcasts meshes via action cable' do
      expect(ActionCable.server).to receive(:broadcast)

      post :update_or_create, params: mesh_params
    end

    context 'without objects json' do
      it 'does nothing' do
        expect { post :update_or_create, params: { board_session_id: board_session.id } }.not_to(
          change { board_session.meshes.count }
        )
      end
    end
  end
end
