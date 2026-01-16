class CreateActivityLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :activity_logs do |t|
      t.references :actor, null: false, foreign_key: { to_table: :users }
      t.string :action, null: false
      t.string :record_type, null: false
      t.integer :record_id, null: false
      t.json :metadata, default: {}

      t.timestamps
    end

    add_index :activity_logs, %i[record_type record_id]
  end
end
