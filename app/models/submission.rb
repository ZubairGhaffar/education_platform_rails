# app/models/submission.rb
class Submission < ApplicationRecord
  belongs_to :assignment
  belongs_to :user
  has_one :grade, dependent: :destroy  # One grade per submission

  has_one_attached :document

  validates :user_id, uniqueness: { scope: :assignment_id }
  validate :document_attached

  before_save :set_submitted_at

  # Delegate grade methods to the grade object
  delegate :points_earned, :max_points, :feedback, :percentage, :graded?, to: :grade, allow_nil: true

  def total_score
    grade&.points_earned.to_f
  end

  def grade_status
    if graded?
      "Graded"
    elsif submitted_at.present?
      "Submitted"
    else
      "Not Submitted"
    end
  end

  # Ensure a grade object exists
  def build_grade_if_needed
    build_grade unless grade
  end

  private

  def document_attached
    errors.add(:document, "must be attached") unless document.attached?
  end

  def set_submitted_at
    self.submitted_at ||= Time.current
  end
end
