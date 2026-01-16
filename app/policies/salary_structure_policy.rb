class SalaryStructurePolicy < ApplicationPolicy
  def index?
    admin_or_hr? || employee?
  end

  def show?
    return true if admin_or_hr?

    record.employee.user_id == user.id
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
      return scope.all if admin_or_hr?
      return scope.joins(:employee).where(employees: { user_id: user.id }) if user&.role_employee?

      scope.none
    end
  end
end
