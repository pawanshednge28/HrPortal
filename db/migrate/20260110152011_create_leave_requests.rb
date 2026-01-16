class CreateLeaveRequests < ActiveRecord::Migration[8.1]
  def change
    create_table :leave_requests do |t|
      t.references :employee, null: false, foreign_key: true
      t.references :leave_type, null: false, foreign_key: true
      t.date :start_date, null: false
      t.date :end_date, null: false
      t.text :reason, null: false
      t.string :status, null: false, default: "pending"
      t.date :applied_on
      t.references :manager, foreign_key: { to_table: :users }
      t.references :hr, foreign_key: { to_table: :users }

      t.timestamps
    end

    add_index :leave_requests, :status
  end
end
