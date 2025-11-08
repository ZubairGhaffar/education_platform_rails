class AssignmentMailer < ApplicationMailer
  default from: "education-platform@example.com"

  def new_assignment_notification(assignment)
    @assignment = assignment
    @course = assignment.course
    @professor = assignment.professor

    # Get all enrolled students
    @students = @course.students

    # Send individual emails to each student
    @students.each do |student|
      @student = student
      mail(
        to: student.email,
        subject: "New Assignment: #{@assignment.title} - #{@course.title}"
      )
    end
  end

  def assignment_updated_notification(assignment)
    @assignment = assignment
    @course = assignment.course
    @students = @course.students

    @students.each do |student|
      @student = student
      mail(
        to: student.email,
        subject: "Assignment Updated: #{@assignment.title} - #{@course.title}"
      )
    end
  end

  def assignment_due_reminder(assignment, student)
    @assignment = assignment
    @course = assignment.course
    @student = student

    mail(
      to: student.email,
      subject: "Reminder: #{@assignment.title} due soon - #{@course.title}"
    )
  end
end
