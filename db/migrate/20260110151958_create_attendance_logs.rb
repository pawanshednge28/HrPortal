class CreateAttendanceLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :attendance_logs do |t|
      t.references :employee, null: false, foreign_key: true
      t.date :date, null: false
      t.string :status, null: false
      t.datetime :check_in
      t.datetime :check_out
      t.text :notes
      t.references :edited_by, foreign_key: { to_table: :users }

      t.timestamps
    end

    add_index :attendance_logs, %i[employee_id date], unique: true
  end
end
