class ApplicationsController < ApplicationController
  before_action :set_job
  before_action :set_application, only: %i[update]

  def new
    authorize Application, :new?

    if current_user.applications.exists?(job: @job)
      redirect_to @job, alert: "You have already applied for this job."
    else
      @application = @job.applications.build(user: current_user)
    end
  end

  def create
    authorize Application, :create?

    @application = @job.applications.build(application_params.merge(user: current_user))
    if @application.save
      redirect_to candidate_user? ? candidate_root_path : @job, notice: "Application submitted successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def index
    authorize @job, :applications?
    @applications = @job.applications.includes(:user, resume_attachment: :blob).recent
  end

  def update
    authorize @application, :update?

    if @application.update(application_update_params)
      redirect_back fallback_location: job_applications_path(@job), notice: "Application status updated."
    else
      redirect_back fallback_location: job_applications_path(@job), alert: "Unable to update application status."
    end
  end

  private

  def set_job
    @job = Job.find(params[:job_id])
  end

  def set_application
    @application = @job.applications.find(params[:id])
  end

  def application_params
    params.require(:application).permit(:cover_letter, :resume)
  end

  def application_update_params
    params.require(:application).permit(:status)
  end
end