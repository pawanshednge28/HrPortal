class CreatePayrollRecords < ActiveRecord::Migration[8.1]
  def change
    create_table :payroll_records do |t|
      t.references :employee, null: false, foreign_key: true
      t.date :pay_period, null: false
      t.decimal :basic, null: false, precision: 12, scale: 2
      t.decimal :allowances, precision: 12, scale: 2, default: 0
      t.decimal :deductions, precision: 12, scale: 2, default: 0
      t.decimal :net_pay, precision: 12, scale: 2
      t.string :status, null: false, default: "draft"

      t.timestamps
    end

    add_index :payroll_records, %i[employee_id pay_period], unique: true
  end
end
