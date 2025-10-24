class UserPolicy < ApplicationPolicy
  def index?
    user.admin?
  end

  def show?
    user.admin? || user == record
  end

  def create?
    user.admin?
  end

  def new?
    user.admin?
  end

  def update?
    user.admin? || user == record
  end

  def edit?
    user.admin? || user == record
  end

  def destroy?
    user.admin?
  end

  def update_role?
    user.admin?
  end

  class Scope < Scope
    def resolve
      if user.admin?
        scope.all
      else
        scope.where(id: user.id)
      end
    end
  end
end
