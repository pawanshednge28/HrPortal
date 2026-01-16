# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
departments = %w[Engineering HR Finance Operations].map do |name|
  Department.find_or_create_by!(name: name)
end

admin_user = User.find_or_create_by!(email: "admin@company.com") do |user|
  user.first_name = "Admin"
  user.last_name = "User"
  user.password = "password123"
  user.role = "admin"
end

hr_user = User.find_or_create_by!(email: "hr@company.com") do |user|
  user.first_name = "Hannah"
  user.last_name = "HR"
  user.password = "password123"
  user.role = "hr"
end

manager_user = User.find_or_create_by!(email: "manager@company.com") do |user|
  user.first_name = "Mark"
  user.last_name = "Manager"
  user.password = "password123"
  user.role = "manager"
end

employee_user = User.find_or_create_by!(email: "employee@company.com") do |user|
  user.first_name = "Evan"
  user.last_name = "Employee"
  user.password = "password123"
  user.role = "employee"
end

manager_employee = Employee.find_or_create_by!(user: manager_user) do |employee|
  employee.department = departments.first
  employee.employee_code = "EMP-1001"
  employee.designation = "Engineering Manager"
  employee.joining_date = Date.current - 400
  employee.employment_type = "full_time"
  employee.status = "active"
  employee.phone = "555-100-1000"
end

employee_record = Employee.find_or_create_by!(user: employee_user) do |employee|
  employee.department = departments.first
  employee.employee_code = "EMP-1002"
  employee.designation = "Software Engineer"
  employee.joining_date = Date.current - 200
  employee.employment_type = "full_time"
  employee.status = "active"
  employee.reporting_manager = manager_employee
  employee.phone = "555-100-2000"
end

Employee.find_or_create_by!(user: admin_user) do |employee|
  employee.department = departments[1]
  employee.employee_code = "EMP-0001"
  employee.designation = "Administrator"
  employee.joining_date = Date.current - 800
  employee.employment_type = "full_time"
  employee.status = "active"
  employee.phone = "555-000-0001"
end

Employee.find_or_create_by!(user: hr_user) do |employee|
  employee.department = departments[1]
  employee.employee_code = "EMP-0002"
  employee.designation = "HR Lead"
  employee.joining_date = Date.current - 600
  employee.employment_type = "full_time"
  employee.status = "active"
  employee.phone = "555-000-0002"
end

leave_types = [
  { name: "Casual Leave", code: "CL", default_days: 12 },
  { name: "Sick Leave", code: "SL", default_days: 10 },
  { name: "Paid Leave", code: "PL", default_days: 15 },
  { name: "Unpaid Leave", code: "UL", default_days: 0 },
  { name: "Work From Home", code: "WFH", default_days: 20 }
].map do |attrs|
  LeaveType.find_or_create_by!(code: attrs[:code]) { |lt| lt.assign_attributes(attrs) }
end

[manager_employee, employee_record].each do |employee|
  leave_types.each do |leave_type|
    LeaveBalance.find_or_create_by!(employee: employee, leave_type: leave_type) do |balance|
      balance.balance = leave_type.default_days
    end
  end
end

Announcement.find_or_create_by!(title: "Welcome to the HR Portal") do |announcement|
  announcement.body = "This portal centralizes attendance, leave approvals, and HR updates."
  announcement.pinned = true
  announcement.created_by = hr_user
end
