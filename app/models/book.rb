class Book < ApplicationRecord
  belongs_to :author
  has_many :loans
  validates :title, presence: true, length: { minimum: 2 }
  validates :year, numericality: { only_integer: true }

  def self.ransackable_attributes(auth_object = nil)
    ["id", "title", "year", "author_id", "created_at", "updated_at"]
  end

  def self.ransackable_associations(auth_object = nil)
    ["author", "loans"]
  end
end
