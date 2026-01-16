class CreateEmployeeDocuments < ActiveRecord::Migration[8.1]
  def change
    create_table :employee_documents do |t|
      t.references :employee, null: false, foreign_key: true
      t.string :document_type, null: false
      t.text :description

      t.timestamps
    end
  end
end
