class EmployeeRequest < ApplicationRecord
  belongs_to :employee

  has_one_attached :attachment

  REQUEST_TYPES = %w[ReimbursementRequest WorkFromHomeRequest OnDutyRequest].freeze

  enum :status, {
    pending: "pending",
    approved: "approved",
    rejected: "rejected",
    cancelled: "cancelled"
  }, default: "pending", prefix: true

  validates :reason, presence: true
  validates :type, inclusion: { in: REQUEST_TYPES }
end
