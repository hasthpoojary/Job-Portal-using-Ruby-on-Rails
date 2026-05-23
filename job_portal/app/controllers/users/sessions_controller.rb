module Users
  class SessionsController < Devise::SessionsController
    skip_before_action :authenticate_user!, raise: false
  end
end