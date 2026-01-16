class LeaveType < ApplicationRecord
  has_many :leave_balances, dependent: :restrict_with_error
  has_many :leave_requests, dependent: :restrict_with_error

  validates :name, :code, presence: true
  validates :code, uniqueness: { case_sensitive: false }
  validates :yearly_limit, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
end
