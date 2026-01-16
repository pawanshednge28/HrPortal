class EmployeePolicy < ApplicationPolicy
  def index?
    admin_or_hr? || manager?
  end

  def show?
    return true if admin_or_hr?
    return true if manager? && user.manager_of?(record)

    record.user_id == user.id
  end

  def create?
    admin_or_hr?
  end

  def update?
    return true if admin_or_hr?

    record.user_id == user.id
  end

  def destroy?
    admin_or_hr?
  end

  class Scope < Scope
    def resolve
      return scope.all if admin_or_hr?
      return scope.where(user_id: user.id) if user&.role_employee?
      return scope.joins(:reporting_manager).where(reporting_manager: { user_id: user.id }) if manager?

      scope.none
    end
  end
end
