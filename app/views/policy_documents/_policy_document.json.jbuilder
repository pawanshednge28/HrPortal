json.extract! policy_document, :id, :title, :category, :requires_acknowledgement, :created_by_id, :created_at, :updated_at
json.url policy_document_url(policy_document, format: :json)
