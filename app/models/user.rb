class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum :role, {
    admin: "admin",
    hr: "hr",
    manager: "manager",
    employee: "employee"
  }, default: "employee", prefix: true

  has_one :employee, dependent: :destroy
  has_many :activity_logs, foreign_key: :actor_id, dependent: :nullify
  has_many :created_announcements, class_name: "Announcement", foreign_key: :created_by_id, dependent: :nullify
  has_many :created_policy_documents, class_name: "PolicyDocument", foreign_key: :created_by_id, dependent: :nullify
  has_many :approvals, foreign_key: :approved_by_id, dependent: :nullify
  has_many :reviewed_attendance_corrections, class_name: "AttendanceCorrectionRequest", foreign_key: :reviewed_by_id, dependent: :nullify

  has_one_attached :avatar

  # validates :first_name, :last_name, presence: true
  validates :role, inclusion: { in: roles.keys }

  def manager_of?(employee)
    return false if employee.nil?

    employee.reporting_manager&.user_id == id
  end
end
