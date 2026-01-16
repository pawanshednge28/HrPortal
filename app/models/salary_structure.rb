class SalaryStructure < ApplicationRecord
  belongs_to :employee

  validates :basic, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :allowances, :deductions, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

  def net_pay
    (basic || 0) + (allowances || 0) - (deductions || 0)
  end
end
