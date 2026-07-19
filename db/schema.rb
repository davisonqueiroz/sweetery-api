# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_05_24_192724) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "disposal_reasons", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.bigint "created_by_id", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_disposal_reasons_on_name", unique: true
  end

  create_table "disposal_records", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "created_by_id", null: false
    t.bigint "disposal_reason_id", null: false
    t.decimal "estimated_value", precision: 8, scale: 2, null: false
    t.bigint "measurement_unit_id", null: false
    t.bigint "origin_id", null: false
    t.string "origin_type", null: false
    t.decimal "quantity", precision: 10, scale: 3, null: false
    t.integer "record_type", default: 0, null: false
    t.datetime "updated_at", null: false
  end

  create_table "ingredient_categories", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.bigint "created_by_id", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_ingredient_categories_on_name", unique: true
  end

  create_table "ingredient_products", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "brand", default: "no brand", null: false
    t.string "commercial_name", null: false
    t.datetime "created_at", null: false
    t.bigint "created_by_id", null: false
    t.bigint "ingredient_type_id", null: false
    t.bigint "package_measurement_unit_id", null: false
    t.decimal "package_quantity", precision: 10, scale: 3, null: false
    t.datetime "updated_at", null: false
    t.index ["commercial_name", "brand", "package_quantity", "package_measurement_unit_id"], name: "idx_on_commercial_name_brand_package_quantity_packa_ae53049e72", unique: true
  end

  create_table "ingredient_types", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.bigint "base_measurement_unit_id", null: false
    t.datetime "created_at", null: false
    t.bigint "created_by_id", null: false
    t.bigint "ingredient_category_id", null: false
    t.decimal "min_stock", precision: 10, scale: 3, default: "0.0", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_ingredient_types_on_name", unique: true
  end

  create_table "measurement_units", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "code", null: false
    t.decimal "conversion_factor", precision: 10, scale: 2, null: false
    t.datetime "created_at", null: false
    t.bigint "created_by_id", null: false
    t.integer "dimension", null: false
    t.boolean "is_base", default: false, null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_measurement_units_on_code"
    t.index ["dimension"], name: "index_measurement_units_on_dimension", unique: true, where: "((is_base = true) AND (active = true))"
    t.index ["name"], name: "index_measurement_units_on_name"
    t.check_constraint "conversion_factor > 0::numeric", name: "conversion_check"
  end

  create_table "permissions", force: :cascade do |t|
    t.string "action", null: false
    t.datetime "created_at", null: false
    t.string "description"
    t.string "resource", null: false
    t.datetime "updated_at", null: false
    t.index ["resource", "action"], name: "index_permissions_on_resource_and_action", unique: true
  end

  create_table "provide_ingredients", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "created_by_id", null: false
    t.float "delivery_time"
    t.integer "delivery_time_type"
    t.bigint "ingredient_product_id", null: false
    t.decimal "reference_value", precision: 10, scale: 2, null: false
    t.bigint "supplier_id", null: false
    t.datetime "updated_at", null: false
    t.index ["supplier_id", "ingredient_product_id"], name: "idx_on_supplier_id_ingredient_product_id_0832e5c76f", unique: true
    t.check_constraint "delivery_time IS NULL OR delivery_time > 0::double precision"
    t.check_constraint "delivery_time IS NULL OR delivery_time_type IS NOT NULL"
    t.check_constraint "reference_value > 0::numeric"
  end

  create_table "reserved_ingredients", force: :cascade do |t|
    t.datetime "canceled_at", precision: nil
    t.datetime "created_at", null: false
    t.bigint "created_by_id", null: false
    t.bigint "destiny_id", null: false
    t.string "destiny_type", null: false
    t.datetime "expires_at", precision: nil, null: false
    t.decimal "quantity", precision: 10, scale: 3, null: false
    t.integer "status", default: 0, null: false
    t.bigint "stock_item_id", null: false
    t.datetime "updated_at", null: false
    t.index ["destiny_type", "destiny_id"], name: "index_reserved_ingredients_on_destiny"
    t.check_constraint "canceled_at IS NOT NULL OR status <> 2", name: "canceled_reserve_verification"
  end

  create_table "role_permissions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "permission_id", null: false
    t.bigint "role_id", null: false
    t.datetime "updated_at", null: false
    t.index ["role_id", "permission_id"], name: "index_role_permissions_on_role_id_and_permission_id", unique: true
  end

  create_table "roles", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.bigint "created_by_id"
    t.string "description"
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_roles_on_name", unique: true
  end

  create_table "stock_batches", force: :cascade do |t|
    t.string "batch_code", null: false
    t.datetime "created_at", null: false
    t.bigint "created_by_id", null: false
    t.datetime "due_date", precision: nil, null: false
    t.bigint "ingredient_product_id", null: false
    t.datetime "manufactured_at", precision: nil, null: false
    t.string "observation"
    t.datetime "received_at", precision: nil, null: false
    t.bigint "supplier_id"
    t.decimal "unit_cost", precision: 10, scale: 2, null: false
    t.datetime "updated_at", null: false
    t.check_constraint "due_date > manufactured_at", name: "due_not_early_manufactured"
    t.check_constraint "due_date > received_at", name: "due_not_early_received"
  end

  create_table "stock_items", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.decimal "current_quantity", precision: 10, scale: 3, null: false
    t.decimal "initial_quantity", precision: 10, scale: 3, null: false
    t.decimal "reserved_quantity", precision: 10, scale: 3, default: "0.0", null: false
    t.integer "status", default: 0, null: false
    t.bigint "stock_batch_id", null: false
    t.bigint "stock_location_id", null: false
    t.datetime "updated_at", null: false
    t.check_constraint "reserved_quantity <= current_quantity", name: "reserved_not_greater_than_current"
  end

  create_table "stock_location_types", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.bigint "created_by_id", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_stock_location_types_on_name", unique: true
  end

  create_table "stock_locations", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.boolean "is_sellable", default: false, null: false
    t.string "name", null: false
    t.bigint "stock_location_type_id", null: false
    t.datetime "updated_at", null: false
    t.index ["name", "stock_location_type_id"], name: "index_stock_locations_on_name_and_stock_location_type_id", unique: true
  end

  create_table "stock_movements", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "created_by_id", null: false
    t.bigint "destiny_id", null: false
    t.string "destiny_type", null: false
    t.integer "movement_type", default: 0, null: false
    t.string "observation"
    t.decimal "previous_quantity", precision: 10, scale: 3, null: false
    t.decimal "quantity", precision: 10, scale: 3, null: false
    t.decimal "resulting_quantity", precision: 10, scale: 3, null: false
    t.bigint "reversal_movement_id"
    t.bigint "stock_item_id", null: false
    t.bigint "stock_location_id", null: false
    t.decimal "unit_cost", precision: 10, scale: 2, null: false
    t.datetime "updated_at", null: false
    t.index ["reversal_movement_id"], name: "index_stock_movements_on_reversal_movement_id"
    t.check_constraint "reversal_movement_id IS NOT NULL OR movement_type <> 6", name: "revers_movement_check"
  end

  create_table "suppliers", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "company_name"
    t.datetime "created_at", null: false
    t.bigint "created_by_id", null: false
    t.string "document", null: false
    t.string "fantasy_name"
    t.string "name"
    t.string "observation"
    t.integer "type_supplier", null: false
    t.datetime "updated_at", null: false
    t.index ["company_name"], name: "index_suppliers_on_company_name", unique: true
    t.index ["document"], name: "index_suppliers_on_document", unique: true
    t.index ["fantasy_name"], name: "index_suppliers_on_fantasy_name", unique: true
    t.index ["name"], name: "index_suppliers_on_name", unique: true
    t.check_constraint "type_supplier <> 0 OR name IS NOT NULL AND company_name IS NULL AND fantasy_name IS NULL", name: "pf_name_required"
    t.check_constraint "type_supplier <> 1 OR company_name IS NOT NULL AND name IS NULL", name: "pj_attributes_required"
  end

  create_table "user_roles", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "created_by_id"
    t.bigint "role_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["user_id", "role_id"], name: "index_user_roles_on_user_id_and_role_id", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "jti", null: false
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["jti"], name: "index_users_on_jti", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "disposal_reasons", "users", column: "created_by_id"
  add_foreign_key "disposal_records", "disposal_reasons"
  add_foreign_key "disposal_records", "measurement_units"
  add_foreign_key "disposal_records", "users", column: "created_by_id"
  add_foreign_key "ingredient_categories", "users", column: "created_by_id"
  add_foreign_key "ingredient_products", "ingredient_types"
  add_foreign_key "ingredient_products", "measurement_units", column: "package_measurement_unit_id"
  add_foreign_key "ingredient_products", "users", column: "created_by_id"
  add_foreign_key "ingredient_types", "ingredient_categories"
  add_foreign_key "ingredient_types", "measurement_units", column: "base_measurement_unit_id"
  add_foreign_key "ingredient_types", "users", column: "created_by_id"
  add_foreign_key "measurement_units", "users", column: "created_by_id"
  add_foreign_key "provide_ingredients", "ingredient_products"
  add_foreign_key "provide_ingredients", "suppliers"
  add_foreign_key "provide_ingredients", "users", column: "created_by_id"
  add_foreign_key "reserved_ingredients", "stock_items"
  add_foreign_key "reserved_ingredients", "users", column: "created_by_id"
  add_foreign_key "role_permissions", "permissions"
  add_foreign_key "role_permissions", "roles"
  add_foreign_key "roles", "users", column: "created_by_id"
  add_foreign_key "stock_batches", "ingredient_products"
  add_foreign_key "stock_batches", "suppliers"
  add_foreign_key "stock_batches", "users", column: "created_by_id"
  add_foreign_key "stock_items", "stock_batches"
  add_foreign_key "stock_items", "stock_locations"
  add_foreign_key "stock_location_types", "users", column: "created_by_id"
  add_foreign_key "stock_locations", "stock_location_types"
  add_foreign_key "stock_movements", "stock_items"
  add_foreign_key "stock_movements", "stock_locations"
  add_foreign_key "stock_movements", "stock_movements", column: "reversal_movement_id"
  add_foreign_key "stock_movements", "users", column: "created_by_id"
  add_foreign_key "suppliers", "users", column: "created_by_id"
  add_foreign_key "user_roles", "roles"
  add_foreign_key "user_roles", "users"
  add_foreign_key "user_roles", "users", column: "created_by_id"
end
