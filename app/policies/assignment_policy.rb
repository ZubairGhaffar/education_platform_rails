class AssignmentPolicy < ApplicationPolicy
  def show?
    user.admin? || user.teaching?(record.course) || user.enrolled_in?(record.course)
  end

  def create?
    # For class-level checks (like in index view), allow professors and admins to create assignments
    user.admin? || user.professor?
  end

  def update?
    user.admin? || user.teaching?(record.course)
  end

  def destroy?
    user.admin? || user.teaching?(record.course)
  end

    def view_submissions?
    user.professor? && record.course.professor == user
  end

  class Scope < Scope
    def resolve
      if user.admin?
        scope.all
      elsif user.professor?
        scope.joins(:course).where(courses: { professor_id: user.id })
      else
        scope.joins(course: :enrollments).where(enrollments: { user_id: user.id })
      end
    end
  end
end
