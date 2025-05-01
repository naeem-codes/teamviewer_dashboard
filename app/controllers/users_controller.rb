class UsersController < ApplicationController
  layout "user"
  before_action :authenticate_user!

  def show
    @organization = current_user.organization
  end
end
