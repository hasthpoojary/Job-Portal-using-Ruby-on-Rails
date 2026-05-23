class ApplicationController < ActionController::Base
  include Pundit::Authorization
  include Pagy::Method

  before_action :authenticate_user!

  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  helper_method :admin_user?, :employer_user?, :candidate_user?

  def after_sign_in_path_for(resource)
    return admin_root_path if resource.admin?
    return employer_root_path if resource.employer?
    return candidate_root_path if resource.candidate?

    root_path
  end

  private

  def user_not_authorized
    redirect_back fallback_location: root_path, alert: "You are not authorized to perform that action."
  end

  def admin_user?
    current_user&.admin?
  end

  def employer_user?
    current_user&.employer?
  end

  def candidate_user?
    current_user&.candidate?
  end
end
