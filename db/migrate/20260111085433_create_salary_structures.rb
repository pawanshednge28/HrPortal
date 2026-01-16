class CreateSalaryStructures < ActiveRecord::Migration[8.1]
  def change
    create_table :salary_structures do |t|
      t.references :employee, null: false, foreign_key: true
      t.decimal :basic, null: false, precision: 12, scale: 2
      t.decimal :allowances, precision: 12, scale: 2, default: 0
      t.decimal :deductions, precision: 12, scale: 2, default: 0
      t.date :effective_from

      t.timestamps
    end

    add_index :salary_structures, %i[employee_id effective_from]
  end
end
