class SetupController < ApplicationController
  skip_before_action :authenticate_user!
  before_action :find_user_by_token, only: [ :show, :update ]

  def show
    if @user.setup_token_valid?
      # Show the setup form
    else
      redirect_to new_user_session_path, alert: "Setup link has expired. Please request a new one from your administrator."
    end
  end

  def update
    if @user.setup_token_valid?
      if @user.update(setup_params)
        @user.complete_setup
        sign_in(@user)
        UserMailer.profile_updated(@user).deliver_later
        redirect_to dashboard_path, notice: "Profile setup completed successfully!"
      else
        render :show
      end
    else
      redirect_to new_user_session_path, alert: "Setup link has expired. Please request a new one from your administrator."
    end
  end

  private

  def find_user_by_token
    @user = User.find_by(setup_token: params[:token])
    unless @user
      redirect_to new_user_session_path, alert: "Invalid setup link."
    end
  end

  def setup_params
    params.require(:user).permit(:password, :password_confirmation, :avatar)
  end
end
