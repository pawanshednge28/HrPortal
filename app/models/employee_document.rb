class EmployeeDocument < ApplicationRecord
  belongs_to :employee

  has_one_attached :file

  validates :document_type, presence: true
end
