class Weather < ApplicationRecord
  belongs_to :city
  validates :temperature, presence: true
validates :humidity, numericality: true
end
