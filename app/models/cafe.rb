class Cafe < ApplicationRecord
  belongs_to :neighborhood
  has_many :reviews, dependent: :destroy
  has_many :categorizations, dependent: :destroy
  has_many :tags, through: :categorizations

  validates :name, presence: true
  validates :postal, format: { with: /\A[ABCEGHJ-NPRSTVXY]\d[ABCEGHJ-NPRSTV-Z]\s?\d[ABCEGHJ-NPRSTV-Z]\d\z/i, message: "invalid Canadian postal code" }, allow_blank: true
end
