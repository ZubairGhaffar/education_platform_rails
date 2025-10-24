class EnrollmentPolicy < ApplicationPolicy
  def create?
    # Students can enroll themselves in courses
    user.student?
  end

  def destroy?
    # Students can unenroll themselves, or professors/admins can remove students
    if record.present? && record.user.present?
      user.student? && record.user == user || user.admin? || user.teaching?(record.course)
    else
      # If record doesn't exist or doesn't have a user, only allow if user is student
      # This handles the case where we're checking policy before record is fully built
      user.student?
    end
  end







  class Scope < Scope
    def resolve
      if user.admin?
        scope.all
      elsif user.professor?
        scope.joins(:course).where(courses: { professor_id: user.id })
      else
        scope.where(user: user)
      end
    end
  end
end
