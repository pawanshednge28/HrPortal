class CreateHolidays < ActiveRecord::Migration[8.1]
  def change
    create_table :holidays do |t|
      t.string :name, null: false
      t.date :date, null: false
      t.string :holiday_type, null: false, default: "public_holiday"

      t.timestamps
    end

    add_index :holidays, :date, unique: true
  end
end
