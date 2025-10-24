class Assignment < ApplicationRecord
  belongs_to :course
  belongs_to :professor, class_name: "User"
  has_many :questions, dependent: :destroy
  has_many :submissions, dependent: :destroy

  validates :title, presence: true
  validates :due_date, presence: true
  validates :description, presence: true

  def submitted_by?(user)
    submissions.exists?(user_id: user.id)
  end

  def submission_for(user)
    submissions.find_by(user_id: user.id)
  end
end
