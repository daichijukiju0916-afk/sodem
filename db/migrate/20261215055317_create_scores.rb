class AddLanguageAndModeToScores < ActiveRecord::Migration[7.1]
  def change
    add_column :scores, :language, :string, default: "vi" unless column_exists?(:scores, :language)
    add_column :scores, :game_mode, :string, default: "normal" unless column_exists?(:scores, :game_mode)
    add_column :scores, :dialect, :string unless column_exists?(:scores, :dialect)
    add_column :scores, :avg_time, :float unless column_exists?(:scores, :avg_time)
  end
end