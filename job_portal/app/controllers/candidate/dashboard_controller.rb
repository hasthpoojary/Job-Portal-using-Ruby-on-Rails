module Candidate
  class DashboardController < ApplicationController
    def index
      authorize current_user, :candidate?

      @applications = current_user.applications.includes(job: :user).recent
    end
  end
end