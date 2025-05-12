class DevicesController < ApplicationController
  layout "user"
  before_action :authenticate_user!
  before_action :set_device,    only: %i[show edit update destroy sync]

  def index
    @devices = current_user.devices
    @shared_devices = Device.includes(:tv_group, :user)
                            .where(tv_groups: { public: true }, users: { organization_id: current_user.organization_id })
                            .where.not(teamviewer_device_id: nil)
                            .where.not(user_id: current_user.id)
                            .distinct
  end

  def show; end

  def new
    @device   = current_user.devices.build
    @tv_groups = current_user.tv_groups
  end

  def create
    @device = current_user.devices.build(device_params)
    if @device.save
      redirect_to devices_path, notice: "Device created"
    else
      render :new
    end
  end

  def edit
    @tv_groups = current_user.tv_groups
  end

  def update
    if @device.update(device_params)
      redirect_to device_path(@device), notice: "Device updated"
    else
      render :edit
    end
  end

  def destroy
    @device.destroy
    redirect_to devices_path, notice: "Device deleted"
  end

  def sync
    result = DeviceSyncService.new(@device).call

    if result.success?
      redirect_to @device, notice: result.message
    else
      redirect_to @device, alert: result.message
    end
  end

  private

  def set_device
    @device = current_user.devices.find(params[:id])
  end

  def device_params
    params.require(:device).permit(:name, :description, :teamviewer_account_id, :teamviewer_password, :tv_group_id)
  end
end
