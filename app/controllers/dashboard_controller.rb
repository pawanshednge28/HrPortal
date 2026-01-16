class DashboardController < ApplicationController
  def index
    @announcements = policy_scope(Announcement).active.order(pinned: :desc, created_at: :desc).limit(10)

    employee_scope = policy_scope(Employee)
    leave_scope = policy_scope(LeaveRequest)
    attendance_scope = policy_scope(AttendanceLog)

    @total_employees = employee_scope.count
    @active_employees = employee_scope.where(status: "active").count
    @pending_leaves = leave_scope.where(status: "pending").count

    month_range = Date.current.beginning_of_month..Date.current.end_of_month
    month_logs = attendance_scope.where(date: month_range)
    present_statuses = %w[present wfh half_day late]
    total_logs = month_logs.count
    present_logs = month_logs.where(status: present_statuses).count
    @attendance_percent = total_logs.positive? ? ((present_logs.to_f / total_logs) * 100).round : 0

    today_logs = attendance_scope.where(date: Date.current)
    @present_today = today_logs.where(status: present_statuses).count

    upcoming_range = Date.current..(Date.current + 30)
    @upcoming_holidays = policy_scope(Holiday).where(date: upcoming_range).count
  end
end
