class Note < ApplicationRecord
  belongs_to :city
  validates :content, presence: true
end
