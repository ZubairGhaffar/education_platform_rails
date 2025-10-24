class CoursePolicy < ApplicationPolicy
  def index?
    true
  end

  def show?
    # Allow students to view course details even if not enrolled (so they can enroll)
    # Allow professors/admins to view any course
    user.admin? || user.teaching?(record) || user.enrolled_in?(record) || user.student?
  end

  def create?
    user.admin? || user.professor?
  end

  def update?
    user.admin? || user.teaching?(record)
  end

  def destroy?
    user.admin?
  end

  class Scope < Scope
    def resolve
      if user.admin?
        scope.all
      elsif user.professor?
        scope.where(professor_id: user.id)
      else
        # Students can see all courses (to enroll) but only access enrolled ones for assignments
        scope.all
      end
    end
  end
end
