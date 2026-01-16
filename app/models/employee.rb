class Employee < ApplicationRecord
  belongs_to :user
  belongs_to :department
  belongs_to :reporting_manager, class_name: "Employee", optional: true

  accepts_nested_attributes_for :user, reject_if: :all_blank

  has_many :direct_reports, class_name: "Employee", foreign_key: :reporting_manager_id, dependent: :nullify
  has_many :attendance_logs, dependent: :destroy
  has_many :attendance_correction_requests, dependent: :destroy
  has_many :leave_requests, dependent: :destroy
  has_many :leave_balances, dependent: :destroy
  has_many :payroll_records, dependent: :destroy
  has_many :salary_structures, dependent: :destroy
  has_many :employee_documents, dependent: :destroy
  has_many :policy_acknowledgements, dependent: :destroy
  has_many :employee_requests, dependent: :destroy

  enum :employment_type, {
    full_time: "full_time",
    part_time: "part_time",
    contract: "contract"
  }, prefix: true

  enum :status, {
    active: "active",
    inactive: "inactive",
    resigned: "resigned"
  }, default: "active", prefix: true

  validates :employee_code, presence: true, uniqueness: { case_sensitive: false }
  validates :designation, :joining_date, :employment_type, :status, presence: true

  def label
    name = [user&.first_name, user&.last_name].reject(&:blank?).join(" ")
    email = user&.email
    return [employee_code, email].compact.join(" - ") if name.blank? || email.blank?

    "#{employee_code} - #{name} (#{email})"
  end
end
