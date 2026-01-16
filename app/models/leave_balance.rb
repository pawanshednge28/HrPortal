class LeaveBalance < ApplicationRecord
  belongs_to :employee
  belongs_to :leave_type

  validates :balance, numericality: { greater_than_or_equal_to: 0 }
end
