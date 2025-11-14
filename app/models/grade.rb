# app/models/grade.rb
class Grade < ApplicationRecord
  belongs_to :submission

  validates :points_earned, numericality: { greater_than_or_equal_to: 0, allow_nil: true }
  validates :max_points, numericality: { greater_than_or_equal_to: 0 }
  validate :points_earned_not_exceed_max_points

  def percentage
    return 0 if max_points.zero? || points_earned.nil?
    (points_earned / max_points * 100).round(2)
  end

  def graded?
    points_earned.present?
  end

  private

  def points_earned_not_exceed_max_points
    return unless points_earned.present? && max_points.present?
    if points_earned > max_points
      errors.add(:points_earned, "cannot exceed maximum points (#{max_points})")
    end
  end
end
