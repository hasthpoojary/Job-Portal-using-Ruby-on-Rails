module Employer
  class JobsController < ApplicationController
    before_action :set_job, only: %i[show edit update destroy]

    def index
      authorize current_user, :employer?
      @jobs = current_user.jobs.includes(:applications).order(created_at: :desc)
    end

    def show
      authorize @job, :show?
    end

    def new
      authorize Job, :create?
      @job = current_user.jobs.build
    end

    def create
      authorize Job, :create?
      @job = current_user.jobs.build(job_params)

      if @job.save
        redirect_to employer_job_path(@job), notice: "Job created successfully."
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
        redirect_to employer_job_path(@job), notice: "Job updated successfully."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      authorize @job, :destroy?
      @job.destroy
      redirect_to employer_jobs_path, notice: "Job deleted successfully."
    end

    private

    def set_job
      @job = current_user.jobs.find(params[:id])
    end

    def job_params
      params.require(:job).permit(:title, :description, :company, :location, :salary, :job_type, :status)
    end
  end
end