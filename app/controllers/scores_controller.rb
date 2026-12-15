class ScoresController < ApplicationController
  def index
    scores = Score.order(correct_count: :desc, avg_time: :asc).limit(200)
    render json: scores
  end

  def create
    score = Score.new(score_params)
    if score.save
      render json: score, status: :created
    else
      render json: { errors: score.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def score_params
    params.require(:score).permit(
      :player_name,
      :game_mode,
      :language,
      :dialect,
      :correct_count,
      :max_digits,
      :avg_time
    )
  end
end