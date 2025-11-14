class Answer < ApplicationRecord
  belongs_to :question
  belongs_to :submission

  validates :content, presence: true
end
