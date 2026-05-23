module Admin
  class DashboardController < ApplicationController
    def index
      authorize current_user, :admin?

      @total_users = User.count
      @total_employers = User.employer.count
      @total_candidates = User.candidate.count
      @total_jobs = Job.count
      @total_applications = Application.count
      @recent_applications = Application.includes(:user, :job).recent.limit(10)
    end
  end
end