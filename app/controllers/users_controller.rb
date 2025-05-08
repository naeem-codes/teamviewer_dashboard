class UsersController < ApplicationController
  layout "user"
  before_action :authenticate_user!

  def show
  end
end
