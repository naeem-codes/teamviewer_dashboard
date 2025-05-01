class User < ApplicationRecord
  devise :database_authenticatable, :rememberable, :validatable

  belongs_to :organization

  validates :email, presence: true, uniqueness: { scope: :organization_id }
end
