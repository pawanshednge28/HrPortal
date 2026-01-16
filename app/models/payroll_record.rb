class PayrollRecord < ApplicationRecord
  belongs_to :employee

  has_one_attached :payslip

  enum :status, {
    draft: "draft",
    finalized: "finalized"
  }, default: "draft", prefix: true

  validates :pay_period, :basic, presence: true
  validates :basic, :allowances, :deductions, :net_pay, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
end
