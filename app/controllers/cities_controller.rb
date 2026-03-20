class CitiesController < ApplicationController
  def index
    @cities = City.all

    # 🔍 Search by name
    if params[:search].present?
      @cities = @cities.where("name LIKE ?", "%#{params[:search]}%")
    end

    # 🌍 Filter by country
    if params[:country].present?
      @cities = @cities.where(country: params[:country])
    end

    # 📄 Pagination (Kaminari)
    @cities = @cities.page(params[:page]).per(5)
  end

  def show
    @city = City.find(params[:id])
  end
end