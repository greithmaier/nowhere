# frozen_string_literal: true

class ThreeDFigure < ApplicationRecord
  has_many :meshes
  has_one_attached :gltf_file
end
