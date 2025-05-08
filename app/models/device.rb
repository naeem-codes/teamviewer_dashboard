class Device < ApplicationRecord
  belongs_to :user
  belongs_to :tv_group, optional: true

  validates  :name, presence: true

  def synced? = teamviewer_device_id.present?

  def can_sync?
    user.teamviewer_access_token.present? &&
      teamviewer_account_id.present? &&
      teamviewer_password.present? &&
      tv_group_id.present? &&
      !synced?
  end

  def can_connect?(org)
    user.teamviewer_access_token.present? && synced?
  end
end
