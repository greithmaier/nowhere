# frozen_string_literal: true

require 'spec_helper'

describe UserInterfaceController do
  let(:user) { create(:user) }

  before do
    sign_in(user)
  end

  describe '#toolbow' do
    it 'works' do
      get :toolbox, params: { x: 200, y: 100 }, xhr: true

      expect(response).to render_template(:toolbox)
      expect(assigns(:x)).to be < 200
      expect(assigns(:y)).to be < 100
    end
  end

  describe '#edit_mesh_shape' do
    it 'works' do
      get :edit_mesh_shape, xhr: true

      expect(response).to render_template(:edit_mesh_shape)
    end
  end

  describe '#edit_mesh_color' do
    it 'works' do
      get :edit_mesh_color, xhr: true

      expect(response).to render_template(:edit_mesh_color)
    end
  end

  describe '#edit_mesh_color' do
    it 'works' do
      get :edit_mesh_label, xhr: true

      expect(response).to render_template(:edit_mesh_label)
    end
  end
end
