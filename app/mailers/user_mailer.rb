class UserMailer < ApplicationMailer
  default from: "education-platform@example.com"

  def setup_instructions(user)
    @user = user
    @setup_url = setup_user_url(@user.setup_token)

    mail(
      to: @user.email,
      subject: "Welcome to Education Platform - Complete Your Profile"
    )
  end

  def profile_updated(user)
    @user = user
    mail(
      to: @user.email,
      subject: "Your Profile Has Been Updated"
    )
  end
end
