class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Use string comparison for roles instead of enum to avoid conflicts
  ROLES = %w[student professor admin].freeze

  has_many :enrollments, dependent: :destroy
  has_many :courses, through: :enrollments
  has_many :taught_courses, class_name: "Course", foreign_key: "professor_id", dependent: :destroy
  has_many :created_assignments, class_name: "Assignment", foreign_key: "professor_id", dependent: :destroy
  has_many :submissions, dependent: :destroy
  has_many :answers, through: :submissions

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :role, presence: true, inclusion: { in: ROLES }

  before_validation :set_default_role, on: :create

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

  private

  def set_default_role
    self.role ||= "student"
  end
end
