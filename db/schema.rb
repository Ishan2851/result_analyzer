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

ActiveRecord::Schema[8.1].define(version: 2026_02_08_102625) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "daily_result_stats", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "daily_high"
    t.integer "daily_low"
    t.date "date"
    t.integer "result_count"
    t.string "subject"
    t.datetime "updated_at", null: false
    t.index ["date", "subject"], name: "index_daily_result_stats_on_date_and_subject", unique: true
    t.index ["date"], name: "index_daily_result_stats_on_date"
    t.index ["subject"], name: "index_daily_result_stats_on_subject"
  end

  create_table "monthly_result_averages", force: :cascade do |t|
    t.float "average_daily_high"
    t.float "average_daily_low"
    t.date "calculation_date"
    t.datetime "created_at", null: false
    t.string "subject"
    t.integer "total_result_count"
    t.datetime "updated_at", null: false
    t.index ["calculation_date"], name: "index_monthly_result_averages_on_calculation_date"
    t.index ["subject"], name: "index_monthly_result_averages_on_subject"
  end

  create_table "results", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "marks"
    t.string "student_name"
    t.string "subject"
    t.datetime "updated_at", null: false
    t.index ["subject"], name: "index_results_on_subject"
  end
end
