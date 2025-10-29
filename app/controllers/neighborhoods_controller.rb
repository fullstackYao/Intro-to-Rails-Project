class NeighborhoodsController < ApplicationController
  def index
    @neighborhoods = Neighborhood.order(:name).page(params[:page]).per(20)
  end

  def show
    @neighborhood = Neighborhood.find(params[:id])
    @cafes = @neighborhood.cafes.order(:name).page(params[:page]).per(20)
  end
end
