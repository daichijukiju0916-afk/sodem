class ScoresController < ApplicationController
  def index
    scores = Score.all

    if params[:mode].present? && params[:mode] != "all"
      if params[:mode] == "vi-all"
        scores = scores.where("dialect_mode LIKE ?", "vi-%")
      else
        scores = scores.where(dialect_mode: params[:mode])
      end
    end

    # 正解数が多い順 ＞ 平均タイムが短い順 で上位20件を取得
    top_scores = scores.order(correct_count: :desc, avg_time_ms: :asc).limit(20)
    render json: top_scores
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
      :dialect_mode,
      :correct_count,
      :max_digits,
      :avg_time_ms
    )
  end
end