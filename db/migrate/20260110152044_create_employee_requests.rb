class CreateEmployeeRequests < ActiveRecord::Migration[8.1]
  def change
    create_table :employee_requests do |t|
      t.string :type
      t.references :employee, null: false, foreign_key: true
      t.string :status, null: false, default: "pending"
      t.date :from_date
      t.date :to_date
      t.decimal :amount, precision: 12, scale: 2
      t.text :reason, null: false
      t.text :details
      t.date :applied_on
      t.datetime :approved_on

      t.timestamps
    end

    add_index :employee_requests, :type
    add_index :employee_requests, :status
  end
end
