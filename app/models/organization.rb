class Organization < ApplicationRecord
  validates :name, :contact_email, presence: true

  has_many :users, dependent: :destroy
end
