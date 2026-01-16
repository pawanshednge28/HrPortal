json.extract! attendance_log, :id, :employee_id, :date, :status, :check_in, :check_out, :notes, :edited_by_id, :created_at, :updated_at
json.url attendance_log_url(attendance_log, format: :json)
