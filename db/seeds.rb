

puts "Creating admin user..."
admin = User.create!(
  name: "Admin User",
  email: "admin@example.com",
  password: "password123",
  password_confirmation: "password123",
  role: "admin"
)

puts "Created admin: #{admin.email}"

puts "Creating professors..."
professor1 = User.create!(
  name: "Dr. Smith",
  email: "smith@example.com",
  password: "password123",
  password_confirmation: "password123",
  role: "professor"
)

professor2 = User.create!(
  name: "Dr. Johnson",
  email: "johnson@example.com",
  password: "password123",
  password_confirmation: "password123",
  role: "professor"
)

puts "Created professors"

puts "Creating students..."
students = []
5.times do |i|
  student = User.create!(
    name: "Student #{i + 1}",
    email: "student#{i + 1}@example.com",
    password: "password123",
    password_confirmation: "password123",
    role: "student"
  )
  students << student
  puts "Created student: #{student.email}"
end

puts "Creating courses..."
course1 = Course.create!(
  title: "Introduction to Computer Science",
  description: "Learn the fundamentals of computer science and programming",
  professor_id: professor1.id
)

course2 = Course.create!(
  title: "Advanced Mathematics",
  description: "Deep dive into advanced mathematical concepts",
  professor_id: professor2.id
)

puts "Created courses"

puts "Enrolling students in courses..."
students.each do |student|
  Enrollment.create!(user_id: student.id, course_id: course1.id)
  Enrollment.create!(user_id: student.id, course_id: course2.id)
  puts "Enrolled #{student.name} in courses"
end

puts "Creating assignments..."
assignment1 = Assignment.create!(
  title: "Programming Basics",
  description: "Complete the following programming exercises",
  due_date: 1.week.from_now,
  course_id: course1.id,
  professor_id: professor1.id
)

assignment2 = Assignment.create!(
  title: "Calculus Problems",
  description: "Solve the following calculus problems",
  due_date: 2.weeks.from_now,
  course_id: course2.id,
  professor_id: professor2.id
)

puts "Created assignments"

puts "Creating questions..."
3.times do |i|
  Question.create!(
    assignment_id: assignment1.id,
    content: "Explain what is a variable in programming? (#{i + 1})",
    question_type: "text",
    points: 10
  )
end

3.times do |i|
  Question.create!(
    assignment_id: assignment2.id,
    content: "Solve the integral: ∫x² dx (#{i + 1})",
    question_type: "text",
    points: 15
  )
end

puts "Created questions"

puts "=" * 50
puts "Seeding completed successfully!"
puts "Login credentials:"
puts "Admin: admin@example.com / password123"
puts "Professor: smith@example.com / password123"
puts "Student: student1@example.com / password123"
puts "=" * 50
