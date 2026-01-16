require "csv"

class AttendanceLog < ApplicationRecord
  belongs_to :employee

  belongs_to :edited_by, class_name: "User", optional: true

  def self.to_csv(scope)
    CSV.generate(headers: true) do |csv|
      csv << ["Employee Code", "Employee Name", "Date", "Status", "Check In", "Check Out", "Notes"]
      scope.find_each do |log|
        employee = log.employee
        user = employee.user
        csv << [
          employee.employee_code,
          "#{user.first_name} #{user.last_name}",
          log.date,
          log.status,
          log.check_in,
          log.check_out,
          log.notes
        ]
      end
    end
  end

  enum :status, {
    present: "present",
    absent: "absent",
    half_day: "half_day",
    wfh: "wfh",
    late: "late"
  }, prefix: true

  validates :date, :status, presence: true
end
