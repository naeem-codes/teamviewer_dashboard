class TvGroupsController < ApplicationController
  layout "user"
  before_action :authenticate_user!
  before_action :ensure_mango_rep!

  def index
    @tv_groups = current_user.organization.tv_groups.order(:name)
  end

  def sync
    org    = current_user.organization
    client = TeamviewerClient.new(user: org)
    groups = client.list_groups

    groups.each do |g|
      org.tv_groups
         .find_or_create_by!(group_id: g["id"]) { |tg| tg.name = g["name"] }
    end

    valid_ids = groups.map { |g| g["id"] }
    org.tv_groups.where.not(group_id: valid_ids).destroy_all

    redirect_to tv_groups_path,
                notice: "Groups re-synced with TeamViewer"
  rescue => e
    redirect_to tv_groups_path,
                alert: "Sync failed: #{e.message}"
  end

  private

  def ensure_mango_rep!
    unless current_user.mango_rep?
      redirect_to authenticated_user_root_path,
                  alert: "Not authorized to view TV Groups"
    end
  end
end
