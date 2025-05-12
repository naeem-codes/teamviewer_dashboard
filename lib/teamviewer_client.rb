require "json"
require "httparty"

class TeamviewerClient
  include HTTParty
  base_uri "https://webapi.teamviewer.com/api/v1"
  headers  "Authorization" => "Bearer #{ENV.fetch("TEAMVIEWER_SCRIPT_TOKEN")}",
           "Content-Type" => "application/json"

  def create_user(email:, password:, name:)
    payload = { email:, password:, name:, language: "en" }

    response = self.class.post("/users", body: payload.to_json)
    JSON.parse(response.body)
  end

  def add_device(remotecontrol_id:, groupid:, description: nil, alias_name: nil, password: nil)
    payload = {
      remotecontrol_id: "r#{remotecontrol_id}",
      groupid:           groupid
    }

    payload[:description] = description if description
    payload[:alias]       = alias_name  if alias_name
    payload[:password]    = password    if password

    response = self.class.post("/devices", headers: { 'Content-Type' => 'application/json' }, body: payload.to_json)
    JSON.parse(response.body)
  end

  def create_group(name:)
    resp = self.class.post("/groups",body: { name: name }.to_json)
    JSON.parse(resp.body)
  end

  def share_group(group_id:, users:)
    resp = self.class.post("/groups/#{group_id}/share_group", body: { users: users }.to_json)
    return [] if resp.code == 204
    JSON.parse(resp.body)
  end

  def unshare_group(group_id:, user_ids:)
    resp = self.class.post(
      "/groups/#{group_id}/unshare_group",
      body:    { users: user_ids }.to_json
    )
    return [] if resp.code == 204
    JSON.parse(resp.body) rescue []
  end
end
