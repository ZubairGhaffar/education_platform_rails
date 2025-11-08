class ProfilesController < ApplicationController
  before_action :authenticate_user!

  def show
    @user = current_user
  end

  def edit
    @user = current_user
  end

  def update
    @user = current_user

    # Remove role from params if user is not admin
    update_params = user_params
    update_params.delete(:role) unless current_user.admin?

    # Handle avatar removal
    if update_params[:remove_avatar] == "1"
      @user.avatar.purge if @user.avatar.attached?
      update_params.delete(:avatar)
      update_params.delete(:remove_avatar)
    end

    # Remove password fields if they're blank
    if update_params[:password].blank?
      update_params.delete(:password)
      update_params.delete(:password_confirmation)
    end

    # Check if we're updating password
    updating_password = update_params[:password].present?

    if @user.update(update_params)
      # Re-sign in the user if password was changed
      bypass_sign_in(@user) if updating_password
      redirect_to profile_path, notice: "Profile updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

    def destroy
    @user = current_user
    @user.destroy
    redirect_to root_path, notice: "Your account has been successfully deleted."
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation, :role, :avatar, :remove_avatar)
  end
end