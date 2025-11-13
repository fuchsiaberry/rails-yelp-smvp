class Restaurant < ApplicationRecord
  has_many :reviews, dependent: :destroy

  allowed_categories = [ "chinese", "italian", "japanese", "french", "belgian" ]

  validates :name, presence: true
  validates :category,
    presence: true,
    inclusion: {
      in: allowed_categories,
      message: "%{value} is not a valid category"
    }
end
