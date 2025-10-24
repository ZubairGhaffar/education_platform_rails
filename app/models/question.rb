class Question < ApplicationRecord
  belongs_to :assignment
  has_many :answers, dependent: :destroy

  validates :content, presence: true
  validates :points, numericality: { greater_than_or_equal_to: 0 }
  validates :question_type, inclusion: { in: %w[text multiple_choice] }

  def multiple_choice?
    question_type == "multiple_choice"
  end
end
