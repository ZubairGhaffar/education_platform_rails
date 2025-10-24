class EnrollmentsController < ApplicationController
  before_action :set_course

   def create
    if current_user.enrollment_count >= 6
      redirect_to @course, alert: "You can only enroll in maximum 6 courses. Please drop a course first."
      return
    end

    @enrollment = current_user.enrollments.new(course: @course)

    if @enrollment.save
      redirect_to @course, notice: "Successfully enrolled in the course!"
    else
      redirect_to @course, alert: @enrollment.errors.full_messages.to_sentence
    end
  end

def destroy
  # If user_id is provided, professor/admin is removing a specific student
  # Otherwise, student is unenrolling themselves
  if params[:user_id] && (current_user.admin? || current_user.teaching?(@course))
    @enrollment = @course.enrollments.find_by(user_id: params[:user_id])
  else
    @enrollment = @course.enrollments.find_by(user: current_user)
  end

  authorize @enrollment

  if @enrollment&.destroy
    redirect_to @course, notice: "Successfully unenrolled from the course."
  else
    redirect_to @course, alert: "Unable to unenroll from the course."
  end
end

  private


  def set_course
    @course = Course.find(params[:course_id])
  end
end
