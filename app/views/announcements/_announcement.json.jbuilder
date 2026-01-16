json.extract! announcement, :id, :title, :body, :pinned, :expires_on, :created_by_id, :created_at, :updated_at
json.url announcement_url(announcement, format: :json)
