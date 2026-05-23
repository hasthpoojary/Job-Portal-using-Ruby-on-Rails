module Users
  class RegistrationsController < Devise::RegistrationsController
    skip_before_action :authenticate_user!, raise: false
    before_action :configure_sign_up_params, only: [:create]

    protected

    def configure_sign_up_params
      devise_parameter_sanitizer.permit(:sign_up, keys: %i[name role company_name])
    end

    def sign_up_params
      params.require(:user).permit(:name, :email, :password, :password_confirmation, :role, :company_name).tap do |values|
        values[:role] = "candidate" unless %w[employer candidate].include?(values[:role])
        values[:company_name] = nil unless values[:role] == "employer"
      end
    end

    def after_sign_up_path_for(resource)
      after_sign_in_path_for(resource)
    end
  end
end