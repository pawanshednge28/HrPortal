json.extract! leave_request, :id, :employee_id, :leave_type_id, :start_date, :end_date, :reason, :status, :applied_on, :manager_id, :hr_id, :created_at, :updated_at
json.url leave_request_url(leave_request, format: :json)
