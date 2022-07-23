# frozen_string_literal: true

class BoardSession < ApplicationRecord
  has_many :board_session_users
  has_many :users, through: :board_session_users
  has_many :meshes, dependent: :destroy
end
