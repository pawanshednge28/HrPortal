class DepartmentPolicy < ApplicationPolicy
  def index?
    admin_or_hr?
  end

  def show?
    admin_or_hr?
  end

  def create?
    admin_or_hr?
  end

  def update?
    admin_or_hr?
  end

  def destroy?
    admin_or_hr?
  end

  class Scope < Scope
    def resolve
      admin_or_hr? ? scope.all : scope.none
    end
  end
end
