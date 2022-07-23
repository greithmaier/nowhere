# frozen_string_literal: true

class UserInterfaceController < ApplicationController
  def toolbox
    @x = toolbox_params[:x].to_i - 150
    @y = toolbox_params[:y].to_i - 70
  end

  def edit_mesh_shape; end

  def edit_mesh_color; end

  def edit_mesh_label; end

  private

  def toolbox_params
    params.permit(:x, :y)
  end
end
