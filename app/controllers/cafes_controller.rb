class CafesController < ApplicationController
  def index
    @q = params[:q].to_s.strip
    @tag_id = params[:tag_id]
    scope = Cafe.includes(:neighborhood, :tags).order(:name)
    scope = scope.where("cafes.name ILIKE ?", "%#{@q}%") if @q.present?
    scope = scope.joins(:tags).where(tags: { id: @tag_id }) if @tag_id.present?
    @cafes = scope.page(params[:page]).per(20)
  end

  def show
    @cafe = Cafe.includes(:neighborhood, :reviews, :tags).find(params[:id])
  end
end
