# frozen_string_literal: true

require 'spec_helper'

describe ThreeDFiguresController do
  let(:user) { create(:user) }
  let!(:horsey) { create(:three_d_figure, name: 'Pferdchen') }
  
  before { sign_in(user) }
  
  describe '#index' do
    let!(:finni) { create(:three_d_figure, name: 'Finn') }
  
    it 'returns all available three d figures' do
      get :index

      expect(response.body).to include('Pferdchen')
      expect(response.body).to include('Finn')
    end
  end

  describe '#show' do
    it 'returns gltf file for three_d_figure' do
      get :show, params: { id: horsey.id }

      expect(response.body).to include("#{horsey.id}.gltf")
    end
  end
end
