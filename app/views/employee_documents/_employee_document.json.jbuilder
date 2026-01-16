json.extract! employee_document, :id, :employee_id, :document_type, :description, :created_at, :updated_at
json.url employee_document_url(employee_document, format: :json)
