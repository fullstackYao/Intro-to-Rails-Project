class Tag < ApplicationRecord
  has_many :categorizations, dependent: :destroy
  has_many :cafes, through: :categorizations
  validates :name, presence: true, uniqueness: true
end
