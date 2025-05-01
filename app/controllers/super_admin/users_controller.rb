class SuperAdmin::UsersController < SuperAdmin::ApplicationController
  before_action :set_organization
  before_action :set_user, only: %i[show edit update destroy]

  def index
    @users = @organization.users
  end

  def new
    @user = @organization.users.build
  end

  def create
    @user = @organization.users.build(user_params)
    if @user.save
      redirect_to super_admin_organization_users_path(@organization), notice: "User created."
    else
      render :new
    end
  end

  def edit; end

  def update
    if @user.update(user_params)
      redirect_to super_admin_organization_users_path(@organization), notice: "User updated."
    else
      render :edit
    end
  end

  def show
  end

  def destroy
    @user.destroy
    redirect_to super_admin_organization_users_path(@organization), notice: "User deleted."
  end

  private

  def set_organization
    @organization = Organization.find(params[:organization_id])
  end

  def set_user
    @user = @organization.users.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:email, :password, :password_confirmation)
  end
end
