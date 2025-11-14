# class SubmissionsController < ApplicationController
#   before_action :set_assignment
#   before_action :set_submission, only: [ :show, :update ]



#  def index
#   @submissions = @assignment.submissions.includes(:user)
#   authorize @assignment, :view_submissions?
# end

#   def new
#     # Check if student is already enrolled in the course
#     unless current_user.enrolled_in?(@assignment.course)
#       redirect_to @assignment.course, alert: "You must be enrolled in this course to submit assignments."
#       return
#     end

#     # Check if student already submitted
#     if @assignment.submitted_by?(current_user)
#       redirect_to @assignment, alert: "You have already submitted this assignment."
#       return
#     end

#     @submission = @assignment.submissions.build(user: current_user)
#     authorize @submission
#   end

# def create
#   @submission = @assignment.submissions.build(submission_params)
#   @submission.user = current_user
#   authorize @submission

#   if @submission.save
#     # Redirect back to the assignment show page instead of submission show
#     redirect_to @assignment, notice: "Assignment submitted successfully!"
#   else
#     render :new
#   end
# end

# def show
#   @submission = Submission.find(params[:id])
#   authorize @submission
# end

#   def update
#     authorize @submission
#     if @submission.update(submission_params)
#       redirect_to assignment_submission_path(@assignment, @submission),
#                   notice: "Submission updated successfully!"
#     else
#       render :show
#     end
#   end

#   private

#   def set_assignment
#     @assignment = Assignment.find(params[:assignment_id])
#   end

#   def set_submission
#     @submission = @assignment.submissions.find(params[:id])
#   end

#   def submission_params
#     params.require(:submission).permit(:document, :notes)
#   end
# end


# app/controllers/submissions_controller.rb
class SubmissionsController < ApplicationController
  before_action :set_assignment
  before_action :set_submission, only: [ :show, :update, :edit ]

  def index
    if current_user.professor? && @assignment.course.professor == current_user
      @submissions = @assignment.submissions.includes(:user, :grade).order(created_at: :desc)
    else
      redirect_to assignments_path, alert: "You are not authorized to view these submissions."
      nil
    end
  end

def show
  authorize @submission
  @submission.build_grade_if_needed
end

  def new
    @submission = @assignment.submissions.new
    authorize @submission
  end

  def create
    @submission = @assignment.submissions.new(submission_params)
    @submission.user = current_user
    authorize @submission

    if @submission.save
      redirect_to assignment_submission_path(@assignment, @submission),
                  notice: "Assignment submitted successfully."
    else
      render :new
    end
  end

  def edit
    authorize @submission
  end

  def update
    authorize @submission
    if @submission.update(submission_params)
      redirect_to assignment_submission_path(@assignment, @submission),
                  notice: "Submission updated successfully."
    else
      render :edit
    end
  end

  private

  def set_assignment
    @assignment = Assignment.find(params[:assignment_id])
  end

  def set_submission
    @submission = Submission.find(params[:id])
  end

  def submission_params
    params.require(:submission).permit(:document, :notes)
  end
end
