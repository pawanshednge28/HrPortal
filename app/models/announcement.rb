class Announcement < ApplicationRecord
  belongs_to :created_by, class_name: "User"
  belongs_to :department, optional: true

  validates :title, :body, presence: true

  scope :active, -> { where("expires_on IS NULL OR expires_on >= ?", Date.current) }
end
