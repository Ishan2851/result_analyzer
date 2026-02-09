class AddUniqueIndexToDailyResultStats < ActiveRecord::Migration[8.1]
  def change
    add_index :daily_result_stats, [ :date, :subject ], unique: true
  end
end
