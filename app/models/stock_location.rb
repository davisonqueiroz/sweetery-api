class StockLocation < ApplicationRecord
  include UniqueStringNormalizer
  normalizer :name

  attr_readonly :name, :stock_location_type_id

  validates :name, presence: true
  validates :stock_location_type, presence: true
  validates :active, inclusion: { in: [ true, false ] }
  validates :is_sellable, inclusion: { in: [ true, false ] }
  validates :name, uniqueness: { scope: :stock_location_type }

  belongs_to :stock_location_type

  has_many :destination_stock_movements, as: :destiny, class_name: "StockMovement"
end
