class HolidayPolicy < ApplicationPolicy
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
      scope.all
    end
  end
end
