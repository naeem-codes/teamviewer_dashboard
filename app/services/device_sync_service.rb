class DeviceSyncService
  ServiceResult = Struct.new(:success?, :message)

  def initialize(device)
    @device = device
    @org    = device.organization
    @client = TeamviewerClient.new(user: @org)
  end

  def call
    unless @device.can_sync?(@org)
      return ServiceResult.new(false, "Need TV account ID, password, group, and org connected.")
    end

    resp = @client.add_device(
      remotecontrol_id: @device.teamviewer_account_id,
      groupid:          TvGroup.find(@device.tv_group_id).group_id,
      alias_name:       @device.name,
      description:      @device.description,
      password:         @device.teamviewer_password
    )

    if resp["device_id"]
      @device.update!(teamviewer_device_id: resp["device_id"])
      ServiceResult.new(true, "Synced to TeamViewer")
    else
      err = resp["error_description"] || resp["error"] || "unknown error"
      ServiceResult.new(false, "TV error: #{err}")
    end
  rescue OAuth2::Error => e
    ServiceResult.new(false, "TV auth error: #{e.message}")
  end
end
