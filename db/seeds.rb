# frozen_string_literal: true

ThreeDFigure.destroy_all
BoardSession.destroy_all
User.destroy_all

user = User.create(
  email: 'demo@example.com',
  password: 'demo123',
  password_confirmation: 'demo123'
)

user.board_sessions << BoardSession.create(name: 'Demo Session')

FigureImporter.import