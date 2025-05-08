class User < ApplicationRecord
  devise :database_authenticatable, :rememberable, :validatable

  belongs_to :organization

  has_many :tv_groups, dependent: :destroy
  has_many :devices, dependent: :destroy

  validates :email, presence: true, uniqueness: { scope: :organization_id }

  before_create :create_teamviewer_user!

  private

  def create_teamviewer_user!
    password = SecureRandom.alphanumeric(16)
    resp = TeamviewerClient.new.create_user(email:, password:, name: email.split("+", 2).last.split("@", 2).first)

    if resp["id"]
      self.teamviewer_user_id       = resp["id"]
      self.teamviewer_user_password = password
    else
      err = resp["error_description"] || resp["error"] || "unknown"
      errors.add(:base, "TV user creation failed: #{err}")
      throw :abort
    end
  end
end
