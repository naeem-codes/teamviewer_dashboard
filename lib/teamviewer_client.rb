require "json"
require "httparty"

class TeamviewerClient
  include HTTParty
  base_uri "https://webapi.teamviewer.com/api/v1"
  headers  "Authorization" => "Bearer #{ENV.fetch("TEAMVIEWER_SCRIPT_TOKEN")}",
           "Content-Type" => "application/json"

  API_BASE = "https://webapi.teamviewer.com/api/v1"

  def initialize(user: nil)
    @client = OAuth2::Client.new(
      ENV["TEAMVIEWER_CLIENT_ID"],
      ENV["TEAMVIEWER_CLIENT_SECRET"],
      site: "https://login.teamviewer.com",
      authorize_url: "/oauth2/authorize",
      token_url: "#{API_BASE}/oauth2/token",
      token_method: :post,
      auth_scheme: :request_body
    )

    if user&.teamviewer_access_token
      @access_token = OAuth2::AccessToken.new(
        @client,
        user.teamviewer_access_token,
        refresh_token: user.teamviewer_refresh_token,
        expires_at: user.teamviewer_expires_at.to_i
      )
    else
      @access_token = nil
    end
  end

  def authorize_url(redirect_uri)
    @client.auth_code.authorize_url(redirect_uri: redirect_uri, display: "popup")
  end

  def get_token(code, redirect_uri)
    @access_token = @client.auth_code.get_token(code, redirect_uri: redirect_uri)
  end

  def create_user(email:, password:, name:)
    payload = { email:, password:, name:, language: "en" }

    response = self.class.post("/users", body: payload.to_json)
    JSON.parse(response.body)
  end
end
