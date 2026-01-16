class PolicyDocumentPolicy < ApplicationPolicy
  def index?
    user.present?
  end

  def show?
    user.present?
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

      department_id = user.employee&.department_id
      scope.where(audience: "all").or(scope.where(audience: "department", department_id: department_id))
    end
  end
end
