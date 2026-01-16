class CreatePolicyAcknowledgements < ActiveRecord::Migration[8.1]
  def change
    create_table :policy_acknowledgements do |t|
      t.references :policy_document, null: false, foreign_key: true
      t.references :employee, null: false, foreign_key: true
      t.datetime :acknowledged_at

      t.timestamps
    end
  end
end
