class CreateStockLocations < ActiveRecord::Migration[8.1]
  def change
    create_table :stock_locations do |t|
      t.string :name, null: false
      t.references :stock_location_type, null: false, foreign_key: true, index: false
      t.boolean :is_sellable, null: false, default: false
      t.boolean :active, null: false, default: true

      t.timestamps

      t.index [ :name, :stock_location_type_id ], unique: true
    end
  end
end
