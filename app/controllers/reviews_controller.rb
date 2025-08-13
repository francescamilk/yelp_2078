class ReviewsController < ApplicationController
  before_action :set_restaurant, only: [ :new, :create ]
  def new
    # find the parent restaurant
    # instantiate new empty review for form
    
    # localhost:3000/restaurants/:restaurant_id/reviews/new
    @review = Review.new
  end

  def create
    @review = Review.new(review_params)

    # link the review to its parent restaurant
    @review.restaurant_id = @restaurant.id

    if @review.save 
      redirect_to restaurant_path(@restaurant)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @review = Review.find(params[:id])
    @review.destroy

    redirect_to restaurant_path(@review.restaurant), status: :see_other
  end

  private

  def set_restaurant
    @restaurant = Restaurant.find(params[:restaurant_id])
  end

  def review_params
    params.require(:review).permit(:content)
  end
end
