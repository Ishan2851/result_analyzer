class AddIndexToResultsOnSubject < ActiveRecord::Migration[8.1]
  def change
    add_index :results, :subject
  end
end
