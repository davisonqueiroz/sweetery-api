class CreateStockItems < ActiveRecord::Migration[8.1]
  def change
    create_table :stock_items do |t|
      t.references :stock_batch, null: false, foreign_key: true, index: false
      t.references :stock_location, null: false, foreign_key: true, index: false
      t.decimal :initial_quantity, null: false, precision: 10, scale: 3
      t.decimal :current_quantity, null: false, precision: 10, scale: 3
      t.decimal :reserved_quantity, null: false, default: 0, precision: 10, scale: 3
      t.integer :status, null: false, default: 0

      t.check_constraint " reserved_quantity <= current_quantity", name: "reserved_not_greater_than_current"


      t.timestamps
    end
  end
end
