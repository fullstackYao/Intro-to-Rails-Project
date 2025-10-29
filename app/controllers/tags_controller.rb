class TagsController < ApplicationController
  def show
    @tag = Tag.find(params[:id])
    @cafes = @tag.cafes.order(:name).page(params[:page]).per(20)
    render "cafes/index"
  end
end
