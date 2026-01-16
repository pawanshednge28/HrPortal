class Approval < ApplicationRecord
  belongs_to :approvable, polymorphic: true

  belongs_to :approved_by, class_name: "User", optional: true

  enum :status, {
    pending: "pending",
    approved: "approved",
    rejected: "rejected"
  }, default: "pending", prefix: true

  validates :status, presence: true
end
