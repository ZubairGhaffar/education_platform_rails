class SubmissionPolicy < ApplicationPolicy
  def new?
    # Students can create submissions if they're enrolled and haven't submitted yet
    user.student? && user.enrolled_in?(record.assignment.course) && !record.assignment.submitted_by?(user)
  end

  def create?
    new?
  end

  def show?
    # Student can view their own submission, professors can view submissions for their courses
    user.student? && record.user == user ||
    user.admin? ||
    user.teaching?(record.assignment.course)
  end

  def update?
    show?
  end

  class Scope < Scope
    def resolve
      if user.admin?
        scope.all
      elsif user.professor?
        scope.joins(assignment: :course).where(courses: { professor_id: user.id })
      else
        scope.where(user: user)
      end
    end
  end
end
