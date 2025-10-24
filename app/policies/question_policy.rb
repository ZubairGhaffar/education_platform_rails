class QuestionPolicy < ApplicationPolicy
  def show?
    # Students can view questions if they're enrolled in the course
    # Professors and admins can always view
    user.admin? || user.teaching?(record.assignment.course) || user.enrolled_in?(record.assignment.course)
  end

  def create?
    # Only professors and admins can create questions
    user.admin? || user.teaching?(record.assignment.course)
  end

  def update?
    # Only professors and admins can update questions
    user.admin? || user.teaching?(record.assignment.course)
  end

  def destroy?
    # Only professors and admins can delete questions
    user.admin? || user.teaching?(record.assignment.course)
  end

  class Scope < Scope
    def resolve
      if user.admin?
        scope.all
      elsif user.professor?
        scope.joins(assignment: :course).where(courses: { professor_id: user.id })
      else
        scope.joins(assignment: { course: :enrollments }).where(enrollments: { user_id: user.id })
      end
    end
  end
end
