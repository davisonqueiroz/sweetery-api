class CreateDisposalRecords < ActiveRecord::Migration[8.1]
  def change
    create_table :disposal_records do |t|
      t.integer :record_type, null: false, default: 0
      t.references :origin, polymorphic: true, null: false, index: false
      t.decimal :quantity, null: false, precision: 10, scale: 3
      t.references :measurement_unit, null: false, foreign_key: true, index: false
      t.references :disposal_reason, null: false, foreign_key: true, index: false
      t.decimal :estimated_value, null: false, precision: 8, scale: 2
      t.references :created_by, null: false, foreign_key: { to_table: :users }, index: false

      t.timestamps
    end
  end
end
