class TvGroup < ApplicationRecord
  belongs_to :organization

  has_many :devices, dependent: :destroy

  validates :group_id, presence: true,
                       uniqueness: { scope: :organization_id }
  validates :name,     presence: true
end
