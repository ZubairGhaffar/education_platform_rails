class SidebarComponent < ViewComponent::Base
  include Rails.application.routes.url_helpers

  delegate :current_page?, to: :helpers

  def initialize(user:)
    @user = user
  end

  def render?
    @user.present?
  end
end
