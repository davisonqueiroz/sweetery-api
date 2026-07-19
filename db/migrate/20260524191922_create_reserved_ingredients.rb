class CreateReservedIngredients < ActiveRecord::Migration[8.1]
  def change
    create_table :reserved_ingredients do |t|
      t.references :stock_item, null: false, foreign_key: true, index: false
      t.decimal :quantity, null: false, precision: 10, scale: 3
      t.references :destiny, polymorphic: true, null: false
      t.integer :status, null: false, default: 0
      t.timestamp :expires_at, null: false
      t.references :created_by, null: false, foreign_key: { to_table: :users }, index: false
      t.timestamp :canceled_at

      t.timestamps

      t.check_constraint "canceled_at IS NOT NULL OR status != 2", name: "canceled_reserve_verification"
    end
  end
end
