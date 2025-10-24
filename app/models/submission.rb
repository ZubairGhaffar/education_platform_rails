class Submission < ApplicationRecord
  belongs_to :assignment
  belongs_to :user
  has_many :answers, dependent: :destroy


  has_one_attached :document

  validates :user_id, uniqueness: { scope: :assignment_id }
  validate :document_attached

  before_save :set_submitted_at

  def total_score
    answers.sum(&:points_earned).to_f
  end

  def max_score
    assignment.questions.sum(&:points).to_f
  end

  def percentage
    return 0 if max_score.zero?
    (total_score / max_score * 100).round(2)
  end

  private

  def document_attached
    errors.add(:document, "must be attached") unless document.attached?
  end

  def set_submitted_at
    self.submitted_at ||= Time.current
  end

  private

def submission_params
  params.require(:submission).permit(:document, :notes)
end
end
