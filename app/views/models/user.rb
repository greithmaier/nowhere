# frozen_string_literal: true

class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :board_sessions

  after_destroy :cleanup_board_sessions

  private

  def cleanup_board_sessions
    board_sessions.each do |board_session|
      board_session.destroy unless board_session.users.any?
    end
  end
end
