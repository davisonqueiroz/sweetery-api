class StockItem < ApplicationRecord
  attr_readonly :stock_batch_id, :initial_quantity

  before_validation :set_status

  validates :stock_batch, presence: true
  validates :stock_location, presence: true
  validates :initial_quantity, presence: true, numericality: { greater_than: 0 }
  validates :current_quantity, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :reserved_quantity, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :status, presence: true

  validate :stock_location_available
  validate :reserved_quantity_not_greathen_than_current_quantity

  enum :status, { available: 0, reserved: 1, partial: 2, empty: 3, discarded: 4 }

  belongs_to :stock_batch
  belongs_to :stock_location

  has_many :stock_movements
  has_many :reserved_ingredients
  has_many :destination_stock_movements, as: :destiny, class_name: "StockMovement"
  has_many :destination_reserved_ingredients, as: :destiny, class_name: "ReservedIngredient"
  has_many :disposal_records, as: :origin, class_name: "DisposalRecord"

  private

  def reserved_quantity_not_greathen_than_current_quantity
    return unless reserved_quantity.present? && current_quantity.present?

    unless reserved_quantity <= current_quantity
      errors.add(:reserved_quantity, "must be less than or equal to #{current_quantity}")
    end
  end

  def set_status
    return if discarded?
    return unless reserved_quantity.present? && current_quantity.present?

    self.status =
    if reserved_quantity == current_quantity && !current_quantity.zero?
      :reserved
    elsif reserved_quantity > 0 && reserved_quantity < current_quantity
      :partial
    elsif current_quantity.zero?
      :empty
    else
      :available
    end
  end

  def stock_location_available
      unless stock_location&.active?
        errors.add(:stock_location, "can only in stock location active")
      end
  end
end
