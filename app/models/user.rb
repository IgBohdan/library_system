class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :loans
  has_many :posts
  validates :full_name, presence: true
  validates :email, presence: true

  def self.ransackable_attributes(auth_object = nil)
    ["id", "full_name", "email", "created_at", "updated_at"]
  end

  def self.ransackable_associations(auth_object = nil)
    ["loans", "posts"]
  end
end
