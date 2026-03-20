class City < ApplicationRecord
    has_many :weathers
has_many :notes
validates :name, presence: true
validates :country, presence: true
end

