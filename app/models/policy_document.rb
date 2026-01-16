class PolicyDocument < ApplicationRecord
  belongs_to :created_by, class_name: "User"
  belongs_to :department, optional: true

  has_one_attached :file

  validates :title, presence: true
end
