class JobsController < ApplicationController
  skip_before_action :authenticate_user!, only: %i[index show]

  before_action :set_job, only: %i[show edit update destroy]

  def index
    authorize Job, :index?

    jobs = Job.opened.includes(:user).order(created_at: :desc)
    jobs = jobs.search(params[:search])
    jobs = jobs.by_location(params[:location])
    jobs = jobs.by_job_type(params[:job_type])

    @pagy, @jobs = pagy(jobs)
  end

  def show
    authorize @job, :show?
    @application = current_user&.candidate? ? current_user.applications.find_by(job: @job) || @job.applications.build : nil
    @applicant_count = if current_user&.admin? || @job.user_id == current_user&.id
                         @job.applications.count
                       end
  end

  def new
    authorize Job, :create?
    @job = current_user.jobs.build
  end

  def create
    authorize Job, :create?
    @job = current_user.jobs.build(job_params)

    if @job.save
      redirect_to @job, notice: "Job created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @job, :edit?
  end

  def update
    authorize @job, :update?

    if @job.update(job_params)
      redirect_to @job, notice: "Job updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @job, :destroy?
    @job.destroy
    redirect_to jobs_path, notice: "Job deleted successfully."
  end

  private

  def set_job
    @job = Job.includes(:user, applications: [:user]).find(params[:id])
  end

  def job_params
    params.require(:job).permit(:title, :description, :company, :location, :salary, :job_type, :status)
  end
end