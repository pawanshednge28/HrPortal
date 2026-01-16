class LeaveRequestMailer < ApplicationMailer
  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.leave_request_mailer.status_updated.subject
  #
  def status_updated
    @leave_request = params[:leave_request]
    @employee = @leave_request.employee
    @user = @employee.user

    mail to: @user.email, subject: "Leave request #{@leave_request.status.titleize}"
  end
end
