json.extract! attendance_correction_request, :id, :employee_id, :date, :requested_check_in, :requested_check_out, :reason, :status, :reviewed_by_id, :created_at, :updated_at
json.url attendance_correction_request_url(attendance_correction_request, format: :json)
