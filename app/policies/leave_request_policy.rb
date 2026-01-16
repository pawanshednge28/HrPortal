class LeaveRequestPolicy < ApplicationPolicy
  def index?
    admin_or_hr? || manager? || employee?
  end

  def show?
    return true if admin_or_hr?
    return true if manager? && user.manager_of?(record.employee)

    record.employee.user_id == user.id
  end

  def create?
    admin_or_hr? || employee?
  end

  def update?
    return true if admin_or_hr?
    return true if manager? && user.manager_of?(record.employee)

    record.employee.user_id == user.id && record.status_pending?
  end

  def destroy?
    admin_or_hr? || (record.employee.user_id == user.id && record.status_pending?)
  end

  class Scope < Scope
    def resolve
      return scope.all if admin_or_hr?
      return scope.joins(:employee).where(employees: { user_id: user.id }) if user&.role_employee?
      return scope.joins(:employee).where(employees: { reporting_manager_id: user.employee&.id }) if manager?

      scope.none
    end
  end
end
