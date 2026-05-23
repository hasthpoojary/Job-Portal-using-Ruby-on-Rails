module Admin
  class JobsController < ApplicationController
    before_action :set_job, only: %i[show edit update destroy]

    def index
      authorize current_user, :admin?
      @jobs = Job.includes(:user, :applications).order(created_at: :desc)
    end

    def show
      authorize current_user, :admin?
    end

    def new
      authorize current_user, :admin?
      @job = Job.new
    end

    def create
      authorize current_user, :admin?
      @job = Job.new(job_params)

      if @job.save
        redirect_to admin_job_path(@job), notice: "Job created successfully."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      authorize current_user, :admin?
    end

    def update
      authorize current_user, :admin?

      if @job.update(job_params)
        redirect_to admin_job_path(@job), notice: "Job updated successfully."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      authorize current_user, :admin?
      @job.destroy
      redirect_to admin_jobs_path, notice: "Job deleted successfully."
    end

    private

    def set_job
      @job = Job.find(params[:id])
    end

    def job_params
      params.require(:job).permit(:title, :description, :company, :location, :salary, :job_type, :status, :user_id)
    end
  end
end