# frozen_string_literal: true

class ThreeDFiguresController < ApplicationController
  def index
    render json: ThreeDFigure.all
  end

  def show
    figure = ThreeDFigure.find(params.permit(:id)[:id])

    redirect_to url_for(figure.gltf_file)
  end
end
