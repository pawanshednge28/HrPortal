require "csv"

class LeaveRequest < ApplicationRecord
  belongs_to :employee
  belongs_to :leave_type

  belongs_to :manager, class_name: "User", optional: true
  belongs_to :hr, class_name: "User", optional: true

  has_one_attached :attachment

  enum :status, {
    pending: "pending",
    approved: "approved",
    rejected: "rejected",
    cancelled: "cancelled"
  }, default: "pending", prefix: true

  validates :start_date, :end_date, :reason, presence: true
  validate :valid_date_range
  validate :no_overlapping_leaves, if: -> { start_date.present? && end_date.present? }

  def self.to_csv(scope)
    CSV.generate(headers: true) do |csv|
      csv << ["Employee Code", "Employee Name", "Leave Type", "Start Date", "End Date", "Status", "Applied On"]
      scope.find_each do |request|
        employee = request.employee
        user = employee.user
        csv << [
          employee.employee_code,
          "#{user.first_name} #{user.last_name}",
          request.leave_type.name,
          request.start_date,
          request.end_date,
          request.status,
          request.applied_on
        ]
      end
    end
  end

  private

  def valid_date_range
    return if start_date.blank? || end_date.blank?

    errors.add(:end_date, "must be on or after the start date") if end_date < start_date
  end

  def no_overlapping_leaves
    overlap = employee.leave_requests
                     .where.not(id: id)
                     .where(status: %w[pending approved])
                     .where("start_date <= ? AND end_date >= ?", end_date, start_date)
                     .exists?
    errors.add(:base, "Leave dates overlap with an existing request") if overlap
  end
end
