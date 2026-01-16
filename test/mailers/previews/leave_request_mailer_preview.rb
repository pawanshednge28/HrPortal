# Preview all emails at http://localhost:3000/rails/mailers/leave_request_mailer
class LeaveRequestMailerPreview < ActionMailer::Preview
  # Preview this email at http://localhost:3000/rails/mailers/leave_request_mailer/status_updated
  def status_updated
    LeaveRequestMailer.status_updated
  end
end
