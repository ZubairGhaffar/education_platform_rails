class DashboardController < ApplicationController
  def index
    case current_user.role
    when "admin"
      @courses = Course.all
      @users = User.all
    when "professor"
      @taught_courses = current_user.taught_courses
      @assignments = current_user.created_assignments
    when "student"
      @enrolled_courses = current_user.courses
      @assignments = Assignment.joins(course: :enrollments)
                              .where(enrollments: { user_id: current_user.id })
                              .where("due_date > ?", Time.current)
                              .order(due_date: :asc)
    end
  end
end
