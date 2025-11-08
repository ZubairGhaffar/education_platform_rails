class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :trackable

  # Use string comparison for roles instead of enum to avoid conflicts
  ROLES = %w[student professor admin].freeze

  has_many :enrollments, dependent: :destroy
  has_many :courses, through: :enrollments
  has_many :taught_courses, class_name: "Course", foreign_key: "professor_id", dependent: :destroy
  has_many :created_assignments, class_name: "Assignment", foreign_key: "professor_id", dependent: :destroy
  has_many :submissions, dependent: :destroy
  has_many :answers, through: :submissions

  # Add Active Storage for avatar
  has_one_attached :avatar

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :role, presence: true, inclusion: { in: ROLES }
    validates :password, confirmation: true, allow_blank: true
  validates :password_confirmation, presence: true, if: -> { password.present? }
  

  before_validation :set_default_role, on: :create
  after_create :send_setup_instructions, if: -> { setup_token.present? }


  # Role helper methods
  def student?
    role == "student"
  end

  def professor?
    role == "professor"
  end

  def admin?
    role == "admin"
  end

  def enrolled_in?(course)
    enrollments.exists?(course_id: course.id)
  end

  def teaching?(course)
    taught_courses.exists?(id: course.id)
  end

  def enrollment_count
    enrollments.count
  end

  def can_enroll_in_more_courses?
    student? && enrollment_count < 6
  end

  def courses_remaining
    return 0 unless student?
    [ 0, 6 - enrollment_count ].max
  end

  # Setup token methods
  def generate_setup_token
    self.setup_token = SecureRandom.urlsafe_base64
    self.token_sent_at = Time.current
  end

  def setup_token_valid?
    token_sent_at && token_sent_at > 24.hours.ago
  end

  def complete_setup
    self.setup_token = nil
    self.token_sent_at = nil
    save
  end

   # AVATAR METHODS WITH VARIANTS
  def avatar_thumbnail
    if avatar.attached?
      avatar.variant(resize_to_fill: [150, 150]).processed
    else
      nil
    end
  end

  def avatar_small
    if avatar.attached?
      avatar.variant(resize_to_fill: [80, 80]).processed
    else
      nil
    end
  end

  def avatar_url(size = 150)
    if avatar.attached?
      # Use variant for proper resizing
      Rails.application.routes.url_helpers.rails_blob_url(
        avatar.variant(resize_to_fill: [size, size]), 
        only_path: true
      )
    else
      default_gravatar_url(size)
    end
  rescue => e
    # Fallback to direct URL if variant fails
    Rails.logger.error "Avatar variant error: #{e.message}"
    avatar.attached? ? rails_blob_path(avatar, only_path: true) : default_gravatar_url(size)
  end

  # Simple method to check if avatar exists
  def has_avatar?
    avatar.attached? && avatar.persisted?
  end

  private

  def default_gravatar_url(size = 150)
    hash = Digest::MD5.hexdigest(email.downcase)
    "https://www.gravatar.com/avatar/#{hash}?d=identicon&s=#{size}"
  end

  def set_default_role
    self.role ||= "student"
  end

  def send_setup_instructions
    UserMailer.setup_instructions(self).deliver_later
  end
end
