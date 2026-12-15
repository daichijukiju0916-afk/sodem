class ScoresController < ApplicationController
  def index
    scores = Score.all

    if Score.column_names.include?("game_mode")
      if params[:game_mode] == "sudden"
        scores = scores.where(game_mode: "sudden")
      else
        scores = scores.where(game_mode: [nil, "", "normal"])
      end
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
  rescue StandardError => e
    render json: { error: "#{e.class}: #{e.message}" }, status: :internal_server_error
  end

  def create
    return head :bad_request if score_params[:game_mode] == "practice"

    attrs = score_params.to_h
    if Score.column_names.include?("game_mode")
      attrs["game_mode"] = "normal" if attrs["game_mode"].blank?
    else
      attrs.delete("game_mode")
    end

    score = Score.new(attrs)
    if score.save
      render json: score, status: :created
    else
      render json: { errors: score.errors.full_messages }, status: :unprocessable_entity
    end
  rescue StandardError => e
    render json: { error: "#{e.class}: #{e.message}" }, status: :internal_server_error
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