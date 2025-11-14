# app/policies/submission_policy.rb
class SubmissionPolicy < ApplicationPolicy
  def show?
    # Student can see their own submission, professor can see all submissions for their course
    user.student? && record.user == user ||
    user.professor? && record.assignment.course.professor == user
  end

  def create?
    user.student? && !record.assignment.submitted_by?(user)
  end

  def update?
    user.student? && record.user == user
  end

  def destroy?
    # Allow professors to delete any submission in their course
    # Allow students to delete only their own ungraded submissions
    if user.professor? && record.assignment.course.professor == user
      true
    elsif user.student? && record.user == user && !record.graded?
      true
    else
      false
    end
  end

  def grade?
    user.professor? && record.assignment.course.professor == user
  end

  def view_submissions?
    user.professor? && record.course.professor == user
  end

  class Scope
    def initialize(user, scope)
      @user = user
      @scope = scope
    end

    def resolve
      if @user.admin?
        @scope.all
      elsif @user.professor?
        # Professors can see submissions for assignments in their courses
        @scope.joins(assignment: :course).where(courses: { professor_id: @user.id })
      else
        # Students can only see their own submissions
        @scope.where(user_id: @user.id)
      end
    end
  end
end
