json.extract! payroll_record, :id, :employee_id, :pay_period, :basic, :allowances, :deductions, :net_pay, :status, :created_at, :updated_at
json.url payroll_record_url(payroll_record, format: :json)
