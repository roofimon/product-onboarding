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

ActiveRecord::Schema[8.1].define(version: 2025_11_20_151503) do
  create_table "auctions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "end_date"
    t.time "end_time"
    t.integer "product_id", null: false
    t.integer "provider_id", null: false
    t.date "start_date"
    t.time "start_time"
    t.integer "status"
    t.datetime "updated_at", null: false
    t.index ["product_id"], name: "index_auctions_on_product_id"
    t.index ["provider_id"], name: "index_auctions_on_provider_id"
  end

  create_table "products", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description", null: false
    t.string "name", null: false
    t.decimal "open_price", precision: 10, scale: 2, null: false
    t.decimal "price_per_bid", precision: 10, scale: 2, null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_products_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.boolean "admin", default: false, null: false
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "name", null: false
    t.string "password_digest", null: false
    t.integer "status", default: 0, null: false
    t.string "surname", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["status"], name: "index_users_on_status"
  end

  add_foreign_key "auctions", "products"
  add_foreign_key "auctions", "users", column: "provider_id"
  add_foreign_key "products", "users"
end
