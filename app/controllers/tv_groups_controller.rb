class TvGroupsController < ApplicationController
  layout "user"
  before_action :authenticate_user!

  def index
    @tv_groups = current_user.tv_groups.order(:name)
  end

  def sync
    client = TeamviewerClient.new(user: current_user)
    groups = client.list_groups

    groups.each do |g|
      current_user.tv_groups
         .find_or_create_by!(group_id: g["id"]) { |tg| tg.name = g["name"] }
    end

    valid_ids = groups.map { |g| g["id"] }
    current_user.tv_groups.where.not(group_id: valid_ids).destroy_all

    redirect_to tv_groups_path,
                notice: "Groups re-synced with TeamViewer"
  rescue => e
    redirect_to tv_groups_path,
                alert: "Sync failed: #{e.message}"
  end
end
