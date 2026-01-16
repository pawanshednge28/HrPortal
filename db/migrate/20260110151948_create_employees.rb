class CreateEmployees < ActiveRecord::Migration[8.1]
  def change
    create_table :employees do |t|
      t.references :user, null: false, foreign_key: true
      t.references :department, null: false, foreign_key: true
      t.string :employee_code, null: false
      t.string :designation, null: false
      t.references :reporting_manager, foreign_key: { to_table: :employees }
      t.date :joining_date, null: false
      t.string :employment_type, null: false, default: "full_time"
      t.string :status, null: false, default: "active"
      t.string :phone
      t.text :address
      t.string :emergency_contact_name
      t.string :emergency_contact_phone
      t.date :date_of_birth

      t.timestamps
    end

    add_index :employees, :employee_code, unique: true
  end
end
