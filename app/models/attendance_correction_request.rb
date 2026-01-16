class AttendanceCorrectionRequest < ApplicationRecord
  belongs_to :employee

  belongs_to :reviewed_by, class_name: "User", optional: true

  enum :status, {
    pending: "pending",
    approved: "approved",
    rejected: "rejected"
  }, default: "pending", prefix: true

  validates :date, :reason, presence: true
end
