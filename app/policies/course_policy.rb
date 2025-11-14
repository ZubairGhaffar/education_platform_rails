class CoursePolicy < ApplicationPolicy
  def index?
    true
  end

  def show?
    user.admin? || user.teaching?(record) || user.enrolled_in?(record) || user.student?
  end

  def create?
    user.admin? || user.professor?
  end

  def update?
    user.admin? || user.teaching?(record)
  end

  def destroy?
    user.admin? || user.teaching?(record)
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
