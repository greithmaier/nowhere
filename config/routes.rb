# frozen_string_literal: true

require 'sidekiq/web'

Rails.application.routes.draw do
  mount ActionCable.server => '/cable'
  devise_for :users

  root 'board_sessions#create'

  resources :three_d_figures, only: %i[index show]
  resources :board_sessions, only: %i[index show create destroy]

  get '/new_mesh', to: 'meshes#new'
  get '/scene', to: 'meshes#scene'
  post '/save', to: 'meshes#update_or_create'

  get '/toolbox', to: 'user_interface#toolbox'
  get '/edit_mesh_color', to: 'user_interface#edit_mesh_color'
  get '/edit_mesh_shape', to: 'user_interface#edit_mesh_shape'
  get '/edit_mesh_label', to: 'user_interface#edit_mesh_label'
end
