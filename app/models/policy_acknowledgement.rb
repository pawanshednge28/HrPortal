class PolicyAcknowledgement < ApplicationRecord
  belongs_to :policy_document
  belongs_to :employee
end
