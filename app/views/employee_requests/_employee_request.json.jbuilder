json.extract! employee_request, :id, :type, :employee_id, :status, :from_date, :to_date, :amount, :reason, :details, :applied_on, :approved_on, :created_at, :updated_at
json.url employee_request_url(employee_request, format: :json)
