class Neighborhood < ApplicationRecord
  has_many :cafes, dependent: :destroy
  validates :name, :city, presence: true
end
