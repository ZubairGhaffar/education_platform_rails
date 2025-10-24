class Enrollment < ApplicationRecord
  belongs_to :user
  belongs_to :course

  validates :user_id, uniqueness: { scope: :course_id }
  validate :max_courses_limit, on: :create



  private
    def max_courses_limit
    if user&.student? && user.enrollments.count >= 6
      errors.add(:base, "Students can enroll in maximum 6 courses")
    end
  end
end
