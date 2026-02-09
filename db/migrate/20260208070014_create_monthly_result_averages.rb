class CreateMonthlyResultAverages < ActiveRecord::Migration[8.1]
  def change
    create_table :monthly_result_averages do |t|
      t.date :calculation_date
      t.string :subject
      t.float :average_daily_low
      t.float :average_daily_high
      t.integer :total_result_count

      t.timestamps
    end
    add_index :monthly_result_averages, :calculation_date
    add_index :monthly_result_averages, :subject
  end
end
