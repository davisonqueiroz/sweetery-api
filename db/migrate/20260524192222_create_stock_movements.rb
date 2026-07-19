class CreateStockMovements < ActiveRecord::Migration[8.1]
  def change
    create_table :stock_movements do |t|
      t.references :stock_item, null: false, foreign_key: true, index: false
      t.references :stock_location, null: false, foreign_key: true, index: false
      t.integer :movement_type, null: false, default: 0
      t.decimal :quantity, null: false, precision: 10, scale: 3
      t.decimal :previous_quantity, null: false, precision: 10, scale: 3
      t.decimal :resulting_quantity, null: false, precision: 10, scale: 3
      t.decimal :unit_cost, null: false, precision: 10, scale: 2
      t.references :destiny, polymorphic: true, null: false, index: false
      t.references :reversal_movement, null: true, foreign_key: { to_table: :stock_movements }
      t.string :observation
      t.references :created_by, null: false, foreign_key: { to_table: :users }, index: false

      t.timestamps

      t.check_constraint "reversal_movement_id IS NOT NULL OR movement_type != 6", name: "revers_movement_check"
    end
  end
end
