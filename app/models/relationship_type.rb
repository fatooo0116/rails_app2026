class RelationshipType < ApplicationRecord
  has_many :believers
  validates :name, presence: true, uniqueness: true
end
