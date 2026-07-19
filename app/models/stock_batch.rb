class StockBatch < ApplicationRecord
  attr_readonly :supplier_id, :batch_code,
    :ingredient_product_id, :due_date, :received_at, :manufactured_at,
    :unit_cost, :created_by_id

  validates :ingredient_product, presence: true
  validates :due_date, presence: true
  validates :unit_cost, presence: true, numericality: { greater_than: 0 }
  validates :received_at, presence: true
  validates :created_by, presence: true
  validates :manufactured_at, presence: true
  validates :batch_code, presence: true

  validate :supplier_is_valid
  validate :due_not_early_received
  validate :due_not_early_manufactured

  belongs_to :ingredient_product
  belongs_to :supplier, optional: true
  belongs_to :created_by, class_name: "User", optional: true

  private

  def supplier_is_valid
    return unless supplier.present?

    unless supplier&.active?
        errors.add(:supplier, "must be active")
    end
  end

  def due_not_early_received
    return unless due_date.present? && received_at.present?

    unless due_date > received_at
        errors.add(:due_date, "The due_date cannot be earlier than the received_at")
    end
  end

  def due_not_early_manufactured
    return unless due_date.present? && manufactured_at.present?

    unless due_date > manufactured_at
        errors.add(:due_date, "The due_date cannot be earlier than the manufactured_at")
    end
  end
end
