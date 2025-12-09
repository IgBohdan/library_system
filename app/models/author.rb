class Author < ApplicationRecord
  has_many :books, dependent: :destroy

  validates :name, presence: true
  validates :birth_year, numericality: true

  def self.ransackable_attributes(auth_object = nil)
    ["id", "name", "birth_year", "created_at", "updated_at"]
  end

  def self.ransackable_associations(auth_object = nil)
    ["books"]
  end
end
