class CreateStockBatches < ActiveRecord::Migration[8.1]
  def change
    create_table :stock_batches do |t|
      t.references :ingredient_product, null: false, foreign_key: true, index: false
      t.references :supplier, null: true, foreign_key: true, index: false
      t.string :batch_code, null: false
      t.timestamp :manufactured_at, null: false
      t.timestamp :due_date, null: false
      t.decimal :unit_cost, null: false, precision: 10, scale: 2
      t.timestamp :received_at, null: false
      t.string :observation
      t.references :created_by, null: false, foreign_key: { to_table: :users }, index: false

      t.timestamps

      t.check_constraint "due_date > received_at", name: "due_not_early_received"
      t.check_constraint "due_date > manufactured_at", name: "due_not_early_manufactured"
    end
  end
end
