class CreateLeaveBalances < ActiveRecord::Migration[8.1]
  def change
    create_table :leave_balances do |t|
      t.references :employee, null: false, foreign_key: true
      t.references :leave_type, null: false, foreign_key: true
      t.integer :balance, null: false, default: 0

      t.timestamps
    end

    add_index :leave_balances, %i[employee_id leave_type_id], unique: true
  end
end
