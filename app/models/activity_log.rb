class ActivityLog < ApplicationRecord
  belongs_to :actor, class_name: "User"

  validates :action, :record_type, :record_id, presence: true
end
