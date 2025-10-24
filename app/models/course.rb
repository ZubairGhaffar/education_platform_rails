class Course < ApplicationRecord
  belongs_to :professor, class_name: "User"
  has_many :enrollments, dependent: :destroy
  has_many :students, through: :enrollments, source: :user
  has_many :assignments, dependent: :destroy

  validates :title, presence: true
  validates :description, presence: true

  def enrolled_students
    students.where(role: :student)
  end

    def students
    User.joins(:enrollments).where(enrollments: { course_id: id })
  end
end
