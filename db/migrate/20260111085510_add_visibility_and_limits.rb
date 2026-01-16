class AddVisibilityAndLimits < ActiveRecord::Migration[8.1]
  def change
    add_column :leave_types, :yearly_limit, :integer

    add_column :announcements, :audience, :string, null: false, default: "all"
    add_reference :announcements, :department, foreign_key: true

    add_column :policy_documents, :audience, :string, null: false, default: "all"
    add_reference :policy_documents, :department, foreign_key: true
  end
end
