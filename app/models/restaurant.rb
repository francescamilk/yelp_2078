class Restaurant < ApplicationRecord
  # @restaurant.reviews
  has_many :reviews, dependent: :destroy
end
