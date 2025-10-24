class AssignmentsController < ApplicationController
  before_action :set_assignment, only: [ :show, :edit, :update, :destroy ]
  before_action :set_course, only: [ :new, :create ]

def index
  @assignments = policy_scope(Assignment).includes(:course, :professor).order(created_at: :desc)
end

  def show
  @assignment = Assignment.find(params[:id])
  authorize @assignment
  @questions = @assignment.questions
  @submission = @assignment.submission_for(current_user) if current_user.student?

  # For professor statistics
  if current_user.professor? && @assignment.course.professor == current_user
    @total_students = @assignment.course.students.count
    @submitted_count = @assignment.submissions.count
  end
end

  def new
  @assignment = Assignment.new(course: @course, professor: current_user)
  authorize @assignment
  3.times { @assignment.questions.build } # start with 3 blank question fields
  end


  def create
    @assignment = Assignment.new(assignment_params)
    @assignment.professor = current_user
    authorize @assignment

    if @assignment.save
      redirect_to @assignment, notice: "Assignment was successfully created."
    else
      render :new
    end
  end

def edit
  authorize @assignment
end

def update
  authorize @assignment
  if @assignment.update(assignment_params)
    redirect_to @assignment, notice: "Assignment was successfully updated."
  else
    render :edit
  end
end

  def destroy
    authorize @assignment
    @assignment.destroy
    redirect_to assignments_url, notice: "Assignment was successfully destroyed."
  end

  private

  def set_assignment
    @assignment = Assignment.find(params[:id])
  end

  def set_course
    @course = Course.find(params[:course_id]) if params[:course_id]
  end

  def assignment_params
  params.require(:assignment).permit(
    :title,
    :description,
    :due_date,
    :course_id,
    questions_attributes: [ :id, :content, :question_type, :points, :_destroy ]
  )
  end
end
