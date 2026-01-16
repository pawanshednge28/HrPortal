class Holiday < ApplicationRecord
  enum :holiday_type, {
    public_holiday: "public_holiday",
    weekly_off: "weekly_off"
  }, prefix: true

  validates :name, :date, :holiday_type, presence: true
  validates :date, uniqueness: true
end
