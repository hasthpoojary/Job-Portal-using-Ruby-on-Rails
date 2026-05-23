module Candidate
  class ApplicationsController < ApplicationController
    def index
      authorize current_user, :candidate?
      @applications = current_user.applications.includes(job: :user, resume_attachment: :blob).recent
    end
  end
end