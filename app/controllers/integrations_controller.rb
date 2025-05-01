class IntegrationsController < ApplicationController
  layout "user"
  before_action :authenticate_user!
  before_action :ensure_mango_rep!

  def show
    @connected = current_user.organization.teamviewer_access_token.present?
  end

  def connect
    redirect_to TeamviewerClient.new.authorize_url(callback_integrations_url), allow_other_host: true
  end

  def callback
    client = TeamviewerClient.new
    token = client.get_token(params[:code], callback_integrations_url)
    current_organization = current_user.organization

    current_organization.update!(
      teamviewer_access_token:  token.token,
      teamviewer_refresh_token: token.refresh_token,
      teamviewer_expires_at:    Time.at(token.expires_at)
    )

    client.list_groups.each do |g|
      current_organization.tv_groups.find_or_create_by!(group_id: g["id"]) do |tg|
        tg.name = g["name"]
      end
    end

    redirect_to integrations_path, notice: "Connected with TeamViewer successfully!"
  rescue OAuth2::Error => e
    @error = e.message
    redirect_to integrations_path, alert: "TeamViewer auth failed: #{e.message}"
  end

  private

  def ensure_mango_rep!
    unless current_user.mango_rep?
      redirect_to authenticated_user_root_path, alert: "Not authorized to access Integrations."
    end
  end
end
