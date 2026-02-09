class CreateResults < ActiveRecord::Migration[8.1]
  def change
    create_table :results do |t|
      t.string :student_name
      t.string :subject
      t.integer :marks

      t.timestamps
    end
  end
end
