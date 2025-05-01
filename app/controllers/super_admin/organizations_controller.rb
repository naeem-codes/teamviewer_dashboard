# app/controllers/super_admin/organizations_controller.rb
class SuperAdmin::OrganizationsController < SuperAdmin::ApplicationController
  before_action :set_organization, only: %i[show edit update destroy]

  def index
    @organizations = Organization.all
  end

  def show
    @users = @organization.users
  end

  def new
    @organization = Organization.new
  end

  def create
    @organization = Organization.new(organization_params)
    if @organization.save
      redirect_to super_admin_organization_path(@organization),
                  notice: "Organization created successfully."
    else
      render :new
    end
  end

  def edit; end

  def update
    if @organization.update(organization_params)
      redirect_to super_admin_organization_path(@organization),
                  notice: "Organization updated successfully."
    else
      render :edit
    end
  end

  def destroy
    @organization.destroy
    redirect_to super_admin_organizations_path,
                notice: "Organization deleted."
  end

  private

  def set_organization
    @organization = Organization.find(params[:id])
  end

  def organization_params
    params.require(:organization).permit(:name, :contact_email)
  end
end
