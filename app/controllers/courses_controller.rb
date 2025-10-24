class CoursesController < ApplicationController
  before_action :set_course, only: [ :show, :edit, :update, :destroy ]

def index
  if current_user.student?
    @enrolled_courses = current_user.courses
    # Show only courses that the student is NOT enrolled in
    @available_courses = Course.where.not(id: @enrolled_courses.pluck(:id))
    @courses = Course.all # For the policy scope
  else
    @courses = policy_scope(Course)
    @enrolled_courses = []
    @available_courses = @courses
  end
end

def show
  authorize @course
  @assignments = @course.assignments.order(created_at: :desc)
  @students = @course.enrolled_students

  if current_user.student?
    @is_enrolled = current_user.enrolled_in?(@course)
  else
    @is_enrolled = false
  end

  @show_students_section = current_user.professor? || current_user.admin?
end



  def new
    @course = Course.new
    authorize @course
  end

  def create
    @course = Course.new(course_params)
    @course.professor = current_user.professor? ? current_user : User.professor.first
    authorize @course

    if @course.save
      redirect_to @course, notice: "Course was successfully created."
    else
      render :new
    end
  end

  def edit
    authorize @course
  end

  def update
    authorize @course
    if @course.update(course_params)
      redirect_to @course, notice: "Course was successfully updated."
    else
      render :edit
    end
  end

  def destroy
    authorize @course
    @course.destroy
    redirect_to courses_url, notice: "Course was successfully destroyed."
  end

  private

  def set_course
    @course = Course.find(params[:id])
  end

  def course_params
    params.require(:course).permit(:title, :description)
  end
end
