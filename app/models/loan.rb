class Loan < ApplicationRecord
  belongs_to :user
  belongs_to :book

  validates :loan_date, presence: true

  def self.ransackable_attributes(auth_object = nil)
    ["id", "user_id", "book_id", "loan_date", "return_date", "created_at", "updated_at"]
  end

  def self.ransackable_associations(auth_object = nil)
    ["user", "book"]
  end
end
