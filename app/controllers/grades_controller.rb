# app/controllers/grades_controller.rb
class GradesController < ApplicationController
  before_action :set_submission
  before_action :set_grade, only: [ :edit, :update ]

  def new
    authorize @submission, :grade?
    @submission.build_grade_if_needed
    @grade = @submission.grade
  end

  def create
    authorize @submission, :grade?
    @grade = @submission.build_grade(grade_params)

    if @grade.save
      redirect_to assignment_submission_path(@submission.assignment, @submission),
                  notice: "Grade submitted successfully."
    else
      render :new
    end
  end

  def edit
    authorize @submission, :grade?
  end

  def update
    authorize @submission, :grade?
    if @grade.update(grade_params)
      redirect_to assignment_submission_path(@submission.assignment, @submission),
                  notice: "Grade updated successfully."
    else
      render :edit
    end
  end

  private

  def set_submission
    @submission = Submission.find(params[:submission_id])
    @assignment = @submission.assignment
  end

  def set_grade
    @grade = @submission.grade || @submission.build_grade
  end

  def grade_params
    params.require(:grade).permit(:points_earned, :max_points, :feedback)
  end
end
