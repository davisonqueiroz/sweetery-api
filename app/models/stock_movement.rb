class StockMovement < ApplicationRecord
  ADDITION_TYPES = %w[entry reserve_release inventory_adjustment transfer reversion].freeze
  DEDUCTION_TYPES = %w[reserve consumption discard inventory_adjustment transfer reversion].freeze

  attr_readonly :stock_item_id, :movement_type, :quantity, :previous_quantity,
                  :resulting_quantity, :unit_cost, :destiny_type, :destiny_id,
                  :created_by_id, :reversal_movement_id

  validates :stock_item, presence: true
  validates :stock_location, presence: true
  validates :movement_type, presence: true
  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :previous_quantity, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :resulting_quantity, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :unit_cost, presence: true, numericality: { greater_than: 0 }
  validates :destiny, presence: true
  validates :created_by, presence: true
  validates :reversal_movement, presence: true, if: -> { reversion? }

  validate :movement_type_compatible
  validate :is_reversion

  enum :movement_type, { entry: 0, reserve: 1, reserve_release: 2, consumption: 3, discard: 4,
                        inventory_adjustment: 5, reversion: 6, transfer: 7 }

  belongs_to :stock_item
  belongs_to :stock_location
  belongs_to :destiny, polymorphic: true
  belongs_to :reversal_movement, class_name: "StockMovement", optional: true
  belongs_to :created_by, class_name: "User"

  has_one :reversing_movement, class_name: "StockMovement", foreign_key: :reversal_movement_id

  private

  def movement_type_compatible
    return unless previous_quantity.present? && quantity.present? && resulting_quantity.present?

    if resulting_quantity == quantity + previous_quantity
      errors.add(:movement_type, "this type of operation is not eligible for inventory entry") unless ADDITION_TYPES.include?(movement_type)
    elsif resulting_quantity == previous_quantity - quantity
      errors.add(:movement_type, "this type of operation is not eligible for inventory deduction") unless DEDUCTION_TYPES.include?(movement_type)
    else
      errors.add(:resulting_quantity, "invalid values from resulting_quantity")
    end
  end

  def is_reversion
    return unless reversal_movement.present?

    unless reversion?
      errors.add(:reversal_movement, "this movement not is reversion")
    end
  end
end
