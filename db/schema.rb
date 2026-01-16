# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_01_11_085510) do
  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "activity_logs", force: :cascade do |t|
    t.string "action", null: false
    t.integer "actor_id", null: false
    t.datetime "created_at", null: false
    t.json "metadata", default: {}
    t.integer "record_id", null: false
    t.string "record_type", null: false
    t.datetime "updated_at", null: false
    t.index ["actor_id"], name: "index_activity_logs_on_actor_id"
    t.index ["record_type", "record_id"], name: "index_activity_logs_on_record_type_and_record_id"
  end

  create_table "announcements", force: :cascade do |t|
    t.string "audience", default: "all", null: false
    t.text "body", null: false
    t.datetime "created_at", null: false
    t.integer "created_by_id", null: false
    t.integer "department_id"
    t.date "expires_on"
    t.boolean "pinned", default: false, null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["created_by_id"], name: "index_announcements_on_created_by_id"
    t.index ["department_id"], name: "index_announcements_on_department_id"
    t.index ["pinned"], name: "index_announcements_on_pinned"
  end

  create_table "approvals", force: :cascade do |t|
    t.integer "approvable_id", null: false
    t.string "approvable_type", null: false
    t.datetime "approved_at"
    t.integer "approved_by_id"
    t.text "comment"
    t.datetime "created_at", null: false
    t.string "status", default: "pending", null: false
    t.datetime "updated_at", null: false
    t.index ["approvable_type", "approvable_id"], name: "index_approvals_on_approvable"
    t.index ["approved_by_id"], name: "index_approvals_on_approved_by_id"
  end

  create_table "attendance_correction_requests", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "date"
    t.integer "employee_id", null: false
    t.text "reason"
    t.datetime "requested_check_in"
    t.datetime "requested_check_out"
    t.integer "reviewed_by_id"
    t.string "status"
    t.datetime "updated_at", null: false
    t.index ["employee_id"], name: "index_attendance_correction_requests_on_employee_id"
  end

  create_table "attendance_logs", force: :cascade do |t|
    t.datetime "check_in"
    t.datetime "check_out"
    t.datetime "created_at", null: false
    t.date "date", null: false
    t.integer "edited_by_id"
    t.integer "employee_id", null: false
    t.text "notes"
    t.string "status", null: false
    t.datetime "updated_at", null: false
    t.index ["edited_by_id"], name: "index_attendance_logs_on_edited_by_id"
    t.index ["employee_id", "date"], name: "index_attendance_logs_on_employee_id_and_date", unique: true
    t.index ["employee_id"], name: "index_attendance_logs_on_employee_id"
  end

  create_table "departments", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_departments_on_name", unique: true
  end

  create_table "employee_documents", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "document_type", null: false
    t.integer "employee_id", null: false
    t.datetime "updated_at", null: false
    t.index ["employee_id"], name: "index_employee_documents_on_employee_id"
  end

  create_table "employee_requests", force: :cascade do |t|
    t.decimal "amount", precision: 12, scale: 2
    t.date "applied_on"
    t.datetime "approved_on"
    t.datetime "created_at", null: false
    t.text "details"
    t.integer "employee_id", null: false
    t.date "from_date"
    t.text "reason", null: false
    t.string "status", default: "pending", null: false
    t.date "to_date"
    t.string "type"
    t.datetime "updated_at", null: false
    t.index ["employee_id"], name: "index_employee_requests_on_employee_id"
    t.index ["status"], name: "index_employee_requests_on_status"
    t.index ["type"], name: "index_employee_requests_on_type"
  end

  create_table "employees", force: :cascade do |t|
    t.text "address"
    t.datetime "created_at", null: false
    t.date "date_of_birth"
    t.integer "department_id", null: false
    t.string "designation", null: false
    t.string "emergency_contact_name"
    t.string "emergency_contact_phone"
    t.string "employee_code", null: false
    t.string "employment_type", default: "full_time", null: false
    t.date "joining_date", null: false
    t.string "phone"
    t.integer "reporting_manager_id"
    t.string "status", default: "active", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["department_id"], name: "index_employees_on_department_id"
    t.index ["employee_code"], name: "index_employees_on_employee_code", unique: true
    t.index ["reporting_manager_id"], name: "index_employees_on_reporting_manager_id"
    t.index ["user_id"], name: "index_employees_on_user_id"
  end

  create_table "holidays", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "date"
    t.string "holiday_type"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "leave_balances", force: :cascade do |t|
    t.integer "balance", default: 0, null: false
    t.datetime "created_at", null: false
    t.integer "employee_id", null: false
    t.integer "leave_type_id", null: false
    t.datetime "updated_at", null: false
    t.index ["employee_id", "leave_type_id"], name: "index_leave_balances_on_employee_id_and_leave_type_id", unique: true
    t.index ["employee_id"], name: "index_leave_balances_on_employee_id"
    t.index ["leave_type_id"], name: "index_leave_balances_on_leave_type_id"
  end

  create_table "leave_requests", force: :cascade do |t|
    t.date "applied_on"
    t.datetime "created_at", null: false
    t.integer "employee_id", null: false
    t.date "end_date", null: false
    t.integer "hr_id"
    t.integer "leave_type_id", null: false
    t.integer "manager_id"
    t.text "reason", null: false
    t.date "start_date", null: false
    t.string "status", default: "pending", null: false
    t.datetime "updated_at", null: false
    t.index ["employee_id"], name: "index_leave_requests_on_employee_id"
    t.index ["hr_id"], name: "index_leave_requests_on_hr_id"
    t.index ["leave_type_id"], name: "index_leave_requests_on_leave_type_id"
    t.index ["manager_id"], name: "index_leave_requests_on_manager_id"
    t.index ["status"], name: "index_leave_requests_on_status"
  end

  create_table "leave_types", force: :cascade do |t|
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.integer "default_days"
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.integer "yearly_limit"
    t.index ["code"], name: "index_leave_types_on_code", unique: true
  end

  create_table "payroll_records", force: :cascade do |t|
    t.decimal "allowances", precision: 12, scale: 2, default: "0.0"
    t.decimal "basic", precision: 12, scale: 2, null: false
    t.datetime "created_at", null: false
    t.decimal "deductions", precision: 12, scale: 2, default: "0.0"
    t.integer "employee_id", null: false
    t.decimal "net_pay", precision: 12, scale: 2
    t.date "pay_period", null: false
    t.string "status", default: "draft", null: false
    t.datetime "updated_at", null: false
    t.index ["employee_id", "pay_period"], name: "index_payroll_records_on_employee_id_and_pay_period", unique: true
    t.index ["employee_id"], name: "index_payroll_records_on_employee_id"
  end

  create_table "policy_acknowledgements", force: :cascade do |t|
    t.datetime "acknowledged_at"
    t.datetime "created_at", null: false
    t.integer "employee_id", null: false
    t.integer "policy_document_id", null: false
    t.datetime "updated_at", null: false
    t.index ["employee_id"], name: "index_policy_acknowledgements_on_employee_id"
    t.index ["policy_document_id"], name: "index_policy_acknowledgements_on_policy_document_id"
  end

  create_table "policy_documents", force: :cascade do |t|
    t.string "audience", default: "all", null: false
    t.string "category"
    t.datetime "created_at", null: false
    t.integer "created_by_id", null: false
    t.integer "department_id"
    t.boolean "requires_acknowledgement", default: false, null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["created_by_id"], name: "index_policy_documents_on_created_by_id"
    t.index ["department_id"], name: "index_policy_documents_on_department_id"
  end

  create_table "salary_structures", force: :cascade do |t|
    t.decimal "allowances"
    t.decimal "basic"
    t.datetime "created_at", null: false
    t.decimal "deductions"
    t.date "effective_from"
    t.integer "employee_id", null: false
    t.datetime "updated_at", null: false
    t.index ["employee_id"], name: "index_salary_structures_on_employee_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "first_name", default: "", null: false
    t.string "last_name", default: "", null: false
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.string "role", default: "employee", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["role"], name: "index_users_on_role"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "activity_logs", "users", column: "actor_id"
  add_foreign_key "announcements", "departments"
  add_foreign_key "announcements", "users", column: "created_by_id"
  add_foreign_key "approvals", "users", column: "approved_by_id"
  add_foreign_key "attendance_correction_requests", "employees"
  add_foreign_key "attendance_logs", "employees"
  add_foreign_key "attendance_logs", "users", column: "edited_by_id"
  add_foreign_key "employee_documents", "employees"
  add_foreign_key "employee_requests", "employees"
  add_foreign_key "employees", "departments"
  add_foreign_key "employees", "employees", column: "reporting_manager_id"
  add_foreign_key "employees", "users"
  add_foreign_key "leave_balances", "employees"
  add_foreign_key "leave_balances", "leave_types"
  add_foreign_key "leave_requests", "employees"
  add_foreign_key "leave_requests", "leave_types"
  add_foreign_key "leave_requests", "users", column: "hr_id"
  add_foreign_key "leave_requests", "users", column: "manager_id"
  add_foreign_key "payroll_records", "employees"
  add_foreign_key "policy_acknowledgements", "employees"
  add_foreign_key "policy_acknowledgements", "policy_documents"
  add_foreign_key "policy_documents", "departments"
  add_foreign_key "policy_documents", "users", column: "created_by_id"
  add_foreign_key "salary_structures", "employees"
end
