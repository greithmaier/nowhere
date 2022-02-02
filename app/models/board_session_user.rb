# frozen_string_literal: true

class BoardSessionUser < ApplicationRecord
  belongs_to :board_session
  belongs_to :user
end
