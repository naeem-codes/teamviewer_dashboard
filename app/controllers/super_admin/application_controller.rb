class SuperAdmin::ApplicationController < ActionController::Base
  before_action :authenticate_super_admin!
  layout 'super_admin'
end
