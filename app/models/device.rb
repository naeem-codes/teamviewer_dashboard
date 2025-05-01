class Device < ApplicationRecord
  belongs_to :organization
  belongs_to :tv_group, optional: true

  validates  :name, presence: true

  def synced? = teamviewer_device_id.present?

  def can_sync?(org)
    org.teamviewer_access_token.present? &&
      teamviewer_account_id.present? &&
      teamviewer_password.present? &&
      tv_group_id.present? &&
      !synced?
  end

  def can_connect?(org)
    org.teamviewer_access_token.present? && synced?
  end
end
