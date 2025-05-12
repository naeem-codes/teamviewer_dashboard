class TvGroupsController < ApplicationController
  layout "user"
  before_action :authenticate_user!
  before_action :set_group, only: %i[edit update]

  def index
    @tv_groups = current_user.tv_groups.order(:name)
  end


  def new
    @tv_group = current_user.tv_groups.new
  end

  def create
    @tv_group = current_user.tv_groups.new(tv_group_params.except(:public))
    resp = TeamviewerClient.new.create_group(name: @tv_group.name)

    if resp["id"]
      @tv_group.group_id = resp["id"]
      @tv_group.public   = tv_group_params[:public]

      if @tv_group.save
        redirect_to tv_groups_path, notice: "Group created"
      else
        flash.now[:alert] = "Could not save group locally"
        render :new
      end
    else
      flash.now[:alert] = "TV create failed: #{resp["error_description"] || resp["error"]}"
      render :new
    end
  end

  def edit
  end

  def update
    if @tv_group.update(tv_group_params.except(:shared_permissions))
      redirect_to tv_groups_path, notice: "Group updated"
    else
      render :edit
    end
  end

  private

  def set_group
    @tv_group = current_user.tv_groups.find(params[:id])
  end

  def tv_group_params
    params.require(:tv_group).permit(:name, :public)
  end
end
