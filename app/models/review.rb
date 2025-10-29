class Review < ApplicationRecord
  belongs_to :cafe
  validates :author, presence: true
  validates :rating, inclusion: { in: 1..5 }
end
