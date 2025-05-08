class IntegrationsController < ApplicationController
  layout "user"
  before_action :authenticate_user!

  def show
    @connected = current_user.teamviewer_access_token.present?
  end

  def connect
    redirect_to TeamviewerClient.new.authorize_url(callback_integrations_url), allow_other_host: true
  end

  def callback
    client = TeamviewerClient.new
    token = client.get_token(params[:code], callback_integrations_url)

    current_user.update!(
      teamviewer_access_token:  token.token,
      teamviewer_refresh_token: token.refresh_token,
      teamviewer_expires_at:    Time.at(token.expires_at)
    )

    client.list_groups.each do |g|
      current_user.tv_groups.find_or_create_by!(group_id: g["id"]) do |tg|
        tg.name = g["name"]
      end
    end

    redirect_to integrations_path, notice: "Connected with TeamViewer successfully!"
  rescue OAuth2::Error => e
    @error = e.message
    redirect_to integrations_path, alert: "TeamViewer auth failed: #{e.message}"
  end
end
