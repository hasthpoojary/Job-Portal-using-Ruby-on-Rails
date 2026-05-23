module Admin
  class UsersController < ApplicationController
    before_action :set_user, only: %i[show edit update destroy]

    def index
      authorize current_user, :admin?
      @users = User.order(created_at: :desc)
    end

    def show
      authorize current_user, :admin?
    end

    def new
      authorize current_user, :admin?
      @user = User.new
    end

    def create
      authorize current_user, :admin?
      @user = User.new(user_params)

      if @user.save
        redirect_to admin_user_path(@user), notice: "User created successfully."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      authorize current_user, :admin?
    end

    def update
      authorize current_user, :admin?

      attrs = user_params.dup
      attrs.delete(:password) if attrs[:password].blank?
      attrs.delete(:password_confirmation) if attrs[:password_confirmation].blank?

      if @user.update(attrs)
        redirect_to admin_user_path(@user), notice: "User updated successfully."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      authorize current_user, :admin?

      if @user == current_user
        redirect_to admin_users_path, alert: "You cannot delete your own account while signed in."
      else
        @user.destroy
        redirect_to admin_users_path, notice: "User deleted successfully."
      end
    end

    private

    def set_user
      @user = User.find(params[:id])
    end

    def user_params
      params.require(:user).permit(:name, :email, :password, :password_confirmation, :role, :company_name)
    end
  end
end