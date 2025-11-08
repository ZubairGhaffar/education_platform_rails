class AssignmentsController < ApplicationController
  before_action :set_assignment, only: [ :show, :edit, :update, :destroy ]
  before_action :set_course, only: [ :new, :create ]

  def index
    @assignments = policy_scope(Assignment).includes(:course, :professor).order(created_at: :desc)
  end

  def show
    authorize @assignment
    @questions = @assignment.questions.order(:created_at)
    @submission = @assignment.submission_for(current_user) if current_user.student?

    if current_user.professor? && @assignment.course.professor == current_user
      @total_students = @assignment.course.students.count
      @submitted_count = @assignment.submissions.count
    end
  end

 def new
  @assignment = Assignment.new(professor: current_user)
  @assignment.course = @course if @course
  authorize @assignment

  # Build questions safely
  if @assignment.questions.empty?
    3.times { @assignment.questions.build }
  end
end

  def create
    # Use the course from params or find it from assignment_params
    set_course
    @course ||= Course.find(assignment_params[:course_id]) if assignment_params[:course_id].present?

    if @course.nil?
      redirect_to assignments_path, alert: "Course not found."
      return
    end

    @assignment = @course.assignments.new(assignment_params)
    @assignment.professor = current_user
    authorize @assignment

    if @assignment.save
      AssignmentMailer.new_assignment_notification(@assignment).deliver_later
      redirect_to @assignment, notice: "Assignment was successfully created and students have been notified."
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
    # Look for course_id in both URL params and nested params
    course_id = params[:course_id] || (params[:assignment] && params[:assignment][:course_id])
    @course = Course.find(course_id) if course_id.present?
  rescue ActiveRecord::RecordNotFound
    @course = nil
  end

  def assignment_params
  params.require(:assignment).permit(
    :title,
    :description,
    :due_date,
    :course_id,
    questions_attributes: [
      :id,
      :content,
      :question_type,
      :points,
      :_destroy
    ]
  )
end
end
