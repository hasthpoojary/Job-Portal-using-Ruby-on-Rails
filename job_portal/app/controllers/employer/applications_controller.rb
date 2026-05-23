module Employer
  class ApplicationsController < ApplicationController
    before_action :set_application, only: %i[update]

    def index
      authorize current_user, :employer?
      @applications = Application.includes(:user, :job, resume_attachment: :blob)
                                 .joins(:job)
                                 .where(jobs: { user_id: current_user.id })
                                 .recent
    end

    def update
      authorize @application, :update?

      if @application.update(application_params)
        redirect_back fallback_location: employer_applications_path, notice: "Application status updated."
      else
        redirect_back fallback_location: employer_applications_path, alert: "Unable to update application status."
      end
    end

    private

    def set_application
      @application = Application.joins(:job).where(jobs: { user_id: current_user.id }).find(params[:id])
    end

    def application_params
      params.require(:application).permit(:status)
    end
  end
end