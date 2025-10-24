# In app/controllers/registrations_controller.rb
class RegistrationsController < Devise::RegistrationsController
  before_action :check_registration_allowed, only: [ :new, :create ]

  private

  def check_registration_allowed
    unless current_user&.admin?
      redirect_to root_path, alert: "Only administrators can create new accounts."
    end
  end
end
