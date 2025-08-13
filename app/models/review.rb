class Review < ApplicationRecord
  # @review.restaurant
  belongs_to :restaurant

  validates :content, presence: true, length: { minimum:5, maximum:500 }
end
