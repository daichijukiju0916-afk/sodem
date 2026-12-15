class CreateScores < ActiveRecord::Migration[7.2]
  def change
    create_table :scores do |t|
      t.string :player_name
      t.string :dialect_mode
      t.integer :correct_count
      t.integer :max_digits
      t.integer :avg_time_ms

      t.timestamps
    end
  end
end
