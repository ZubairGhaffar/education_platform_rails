class Answer < ApplicationRecord
  belongs_to :question
  belongs_to :submission

  validates :content, presence: true

  def points_earned
    # Simple scoring - for text questions, assume full points if answered
    # In a real app, you'd implement proper grading logic
    question.points
  end
end
