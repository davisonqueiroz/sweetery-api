class ReservedIngredient < ApplicationRecord
  attr_readonly :stock_item_id, :destiny_id, :destiny_type, :created_by_id, :quantity

  validates :stock_item, presence: true
  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :destiny_id, presence: true
  validates :destiny_type, presence: true
  validates :status, presence: true
  validates :expires_at, presence: true
  validates :created_by, presence: true
  validates :canceled_at, presence: true, if: -> { canceled? }

  validate :is_reservable
  validate :quantity_is_available
  validate :are_canceled

  enum :status, { active: 0, consumed: 1, canceled: 2, discarded: 3 }

  belongs_to :stock_item
  belongs_to :destiny, polymorphic: true
  belongs_to :created_by, class_name: "User"

  private

  def is_reservable
    return unless stock_item.present?

    unless stock_item.available? || stock_item.partial?
      errors.add(:stock_item, "this item is no available to reserve")
    end
  end

  def are_canceled
    return if canceled_at.blank?

    unless canceled_at.present? && canceled?
      errors.add(:canceled_at, "this item not needs canceled_at")
    end
  end

  def quantity_is_available
    return if !stock_item.present? || !quantity.present?

    avaiable = stock_item.current_quantity - stock_item.reserved_quantity

    unless quantity <=  avaiable
      errors.add(:quantity, "this quantity more than is available")
    end
  end
end
