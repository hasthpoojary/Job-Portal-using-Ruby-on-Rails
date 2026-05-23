module Admin
  class ApplicationsController < ApplicationController
    before_action :set_application, only: %i[show edit update destroy]

    def index
      authorize current_user, :admin?
      @applications = Application.includes(:user, :job, resume_attachment: :blob).recent
    end

    def new
      authorize current_user, :admin?
      @application = Application.new(status: "pending")
    end

    def create
      authorize current_user, :admin?
      @application = Application.new(application_params)

      if @application.save
        redirect_to admin_application_path(@application), notice: "Application created successfully."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def show
      authorize current_user, :admin?
    end

    def edit
      authorize current_user, :admin?
    end

    def update
      authorize current_user, :admin?

      if @application.update(application_params)
        redirect_to admin_applications_path, notice: "Application updated successfully."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      authorize current_user, :admin?
      @application.destroy
      redirect_to admin_applications_path, notice: "Application deleted successfully."
    end

    private

    def set_application
      @application = Application.find(params[:id])
    end

    def application_params
      params.require(:application).permit(:cover_letter, :status, :user_id, :job_id, :resume)
    end
  end
end