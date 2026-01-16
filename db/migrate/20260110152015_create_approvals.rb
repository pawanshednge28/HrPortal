class CreateApprovals < ActiveRecord::Migration[8.1]
  def change
    create_table :approvals do |t|
      t.references :approvable, polymorphic: true, null: false
      t.references :approved_by, foreign_key: { to_table: :users }
      t.string :status, null: false, default: "pending"
      t.text :comment
      t.datetime :approved_at

      t.timestamps
    end
  end
end
