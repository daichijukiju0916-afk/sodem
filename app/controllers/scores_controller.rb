class ScoresController < ApplicationController
  def index
    scores = Score.all

    # 通常モード と 一発勝負モード を独立して取得
    if params[:game_mode] == "sudden"
      scores = scores.where(game_mode: "sudden")
    else
      scores = scores.where(game_mode: [nil, "normal"])
    end

    if params[:mode].present? && params[:mode] != "all"
      if params[:mode] == "vi-all"
        scores = scores.where("dialect_mode LIKE ?", "vi-%")
      else
        scores = scores.where(dialect_mode: params[:mode])
      end
    end

    top_scores = scores.order(correct_count: :desc, avg_time_ms: :asc).limit(20)
    render json: top_scores
  end

  def create
    return head :bad_request if score_params[:game_mode] == "practice"

    score = Score.new(score_params)
    score.game_mode = "normal" if score.game_mode.blank?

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
      :dialect_mode,
      :game_mode,
      :correct_count,
      :max_digits,
      :avg_time_ms
    )
  end
end