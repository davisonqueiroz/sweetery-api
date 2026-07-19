class DisposalRecord < ApplicationRecord
  attr_readonly :record_type, :origin_type, :origin_id, :quantity,
                  :measurement_unit_id, :disposal_reason_id, :estimated_value, :created_by_id

  validates :origin, presence: true
  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :measurement_unit, presence: true
  validates :disposal_reason, presence: true
  validates :estimated_value, presence: true, numericality: { greater_than: 0 }
  validates :created_by, presence: true

  enum :record_type, { ingredient: 0, intermediate_product: 1, final_product: 2, display_case: 3   }

  belongs_to :origin, polymorphic: true
  belongs_to :measurement_unit
  belongs_to :disposal_reason
  belongs_to :created_by, class_name: "User"

  has_many :stock_movements, as: :destiny
end
