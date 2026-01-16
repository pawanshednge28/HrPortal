class CreatePolicyDocuments < ActiveRecord::Migration[8.1]
  def change
    create_table :policy_documents do |t|
      t.string :title, null: false
      t.string :category
      t.boolean :requires_acknowledgement, null: false, default: false
      t.references :created_by, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
