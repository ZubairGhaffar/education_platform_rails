class QuestionsController < ApplicationController
  before_action :set_assignment
  before_action :set_question, only: [ :edit, :update, :destroy ]

  def new
    @question = @assignment.questions.build
    authorize @question
  end

  def create
    @question = @assignment.questions.build(question_params)
    authorize @question

    if @question.save
      redirect_to @assignment, notice: "Question was successfully created."
    else
      render :new
    end
  end

  def edit
    authorize @question
  end

  def update
    authorize @question
    if @question.update(question_params)
      redirect_to @assignment, notice: "Question was successfully updated."
    else
      render :edit
    end
  end

  def destroy
    authorize @question
    @question.destroy
    redirect_to @assignment, notice: "Question was successfully destroyed."
  end

  private

  def set_assignment
    @assignment = Assignment.find(params[:assignment_id])
  end

  def set_question
    @question = @assignment.questions.find(params[:id])
  end

  def question_params
    params.require(:question).permit(:content, :question_type, :points)
  end
end
