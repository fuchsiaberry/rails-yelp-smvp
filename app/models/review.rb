class Review < ApplicationRecord
  belongs_to :restaurant

  validates :rating,
    presence: true,
    numericality: { only_integer: true, message: "Must be a whole number" },
    inclusion: { in: 0..5, message: "Must be between 0-5" }
  validates :content, presence: true
end
