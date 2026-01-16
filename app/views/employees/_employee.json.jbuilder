json.extract! employee, :id, :user_id, :department_id, :employee_code, :designation, :reporting_manager_id, :joining_date, :employment_type, :status, :phone, :address, :emergency_contact_name, :emergency_contact_phone, :date_of_birth, :created_at, :updated_at
json.url employee_url(employee, format: :json)
