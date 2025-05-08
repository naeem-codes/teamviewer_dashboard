class TvGroup < ApplicationRecord
  belongs_to :user

  has_many :devices, dependent: :destroy

  validates :group_id, presence: true, uniqueness: { scope: :user_id }
  validates :name,     presence: true
end
