class TvGroup < ApplicationRecord
  belongs_to :user

  has_many :devices, dependent: :destroy

  validates :group_id, presence: true, uniqueness: { scope: :user_id }
  validates :name,     presence: true

  after_save :sync_public_permissions, if: :saved_change_to_public?

  private

  def sync_public_permissions
    client = TeamviewerClient.new
    if public?
      shares = user.organization.users.map do |u|
        { userid:     u.teamviewer_user_id,
          permissions: 'read' }
      end

      client.share_group(group_id: group_id, users: shares)

      update_column(:shared_permissions, shares)
    else
      user_ids = shared_permissions.map { |h| h['userid'] }
      client.unshare_group(group_id: group_id, user_ids: user_ids)
      update_column(:shared_permissions, [])
    end
  end
end
