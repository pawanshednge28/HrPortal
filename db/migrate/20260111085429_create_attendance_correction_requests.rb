class CreateAttendanceCorrectionRequests < ActiveRecord::Migration[8.1]
  def change
    create_table :attendance_correction_requests do |t|
      t.references :employee, null: false, foreign_key: true
      t.date :date, null: false
      t.datetime :requested_check_in
      t.datetime :requested_check_out
      t.text :reason, null: false
      t.string :status, null: false, default: "pending"
      t.references :reviewed_by, foreign_key: { to_table: :users }

      t.timestamps
    end

    add_index :attendance_correction_requests, :status
  end
end
