# frozen_string_literal: true

require 'spec_helper'

describe FigureImporter do
  context 'for new figures' do
    it 'creates records and attaches files' do
      expect { described_class.import }.to (change { ThreeDFigure.count })

      ThreeDFigure.all.sample(3).each do |figure|
        expect(figure.gltf_file).to be_attached
      end
    end
  end

  context 'for already existing figures' do
    let(:figure) { create(:three_d_figure, name: 'Pferd') }

    before do
      figure.gltf_file.attach(
        io: File.open(Rails.root.join("3d_models/Quader.gltf")), 
        filename: "#{figure.id}.gltf"
      )
    end

    it 'updates file by figure-name' do
      expect { described_class.import }.to(
        change{ figure.reload.gltf_file.reload.byte_size }
      )
    end
  end
end
