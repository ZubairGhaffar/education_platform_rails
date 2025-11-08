class UsersController < ApplicationController
  before_action :set_user, only: [ :show, :edit, :update, :destroy ]

  def index
    @users = policy_scope(User).order(created_at: :desc)
    authorize @users
  end

  def show
    authorize @user
  end

  def new
    @user = User.new
    authorize @user
  end







def create
  @user = User.new(user_params)
  authorize @user

  # Generate a random password and setup token
  temp_password = SecureRandom.urlsafe_base64
  @user.password = temp_password
  @user.password_confirmation = temp_password
  @user.generate_setup_token

  if @user.save
    redirect_to users_path, notice: "User was successfully created. Setup instructions have been sent to their email."
  else
    render :new
  end
end








  def edit
    authorize @user
  end

  def update
    authorize @user

    # Only allow admins to change roles
    update_params = if current_user.admin?
                      user_params
    else
                      user_params.except(:role)
    end

    if @user.update(update_params)
      redirect_to @user, notice: "User was successfully updated."
    else
      render :edit
    end
  end

  def destroy
    authorize @user
    @user.destroy
    redirect_to users_path, notice: "User was successfully deleted."
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation, :role)
  end
end
