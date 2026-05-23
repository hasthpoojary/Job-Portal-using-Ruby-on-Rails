module Employer
  class DashboardController < ApplicationController
    def index
      authorize current_user, :employer?

      @jobs = current_user.jobs.includes(:applications).order(created_at: :desc)
      @total_applicants = Application.joins(:job).where(jobs: { user_id: current_user.id }).count
    end
  end
end