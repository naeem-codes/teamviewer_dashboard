class Organization < ApplicationRecord
  before_create :create_teamviewer_user!

  validates :name, :contact_email, presence: true

  has_many :users, dependent: :destroy
  has_many :devices, dependent: :destroy
  has_many :tv_groups, dependent: :destroy

  private

  def create_teamviewer_user!
    password = SecureRandom.alphanumeric(10)

    response = TeamviewerClient.new.create_user(email: contact_email, password:, name:)

    if response["id"]
      self.tv_user_id       = response["id"]
      self.tv_user_password = password

      users.build(email: contact_email, password:, mango_rep: true)
    else
      errors.add(:base, "TeamViewer user creation failed: #{response["error_description"] || response["error"]}")
      throw :abort
    end
  end
end
