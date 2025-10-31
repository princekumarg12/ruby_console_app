require_relative 'student'
require_relative 'course'
require_relative 'enrollment'

def print_menu
  puts "\n--- Student-Course Management ---"
  puts "1. Create Student"
  puts "2. List Students"
  puts "3. Create Course"
  puts "4. List Courses"
  puts "5. Enroll Student in Course"
  puts "6. List Enrollments"
  puts "7. Find Courses by Student"
  puts "8. Find Students by Course"
  puts "9. Exit"
  print "Enter choice: "
end

def create_student
  print "Enter student name: "
  name = gets.chomp
  print "Enter student email: "
  email = gets.chomp
  begin
    Student.new(name, email)
    puts "Student created successfully!"
  rescue => e
    puts "Error: #{e.message}"
  end
end

def list_students
  if Student.all.empty?
    puts "No students found."
  else
    Student.all.each_with_index { |s, i| puts "#{i+1}. #{s}" }
  end
end

def create_course
  print "Enter course title: "
  title = gets.chomp
  print "Enter course code: "
  code = gets.chomp
  begin
    Course.new(title, code)
    puts "Course created successfully!"
  rescue => e
    puts "Error: #{e.message}"
  end
end

def list_courses
  if Course.all.empty?
    puts "No courses found."
  else
    Course.all.each_with_index { |c, i| puts "#{i+1}. #{c}" }
  end
end

def enroll_student
  print "Enter student email: "
  email = gets.chomp
  student = Student.find_by_email(email)
  unless student
    puts "Student not found."
    return
  end

  print "Enter course code: "
  code = gets.chomp
  course = Course.find_by_code(code)
  unless course
    puts "Course not found."
    return
  end

  begin
    Enrollment.new(student, course)
    puts "Enrollment successful!"
  rescue => e
    puts "Error: #{e.message}"
  end
end

def list_enrollments
  if Enrollment.all.empty?
    puts "No enrollments yet."
  else
    Enrollment.all.each_with_index { |e, i| puts "#{i+1}. #{e}" }
  end
end

def find_courses_by_student
  print "Enter student email: "
  email = gets.chomp
  student = Student.find_by_email(email)
  if student.nil?
    puts "Student not found."
    return
  end

  courses = Enrollment.find_courses_by_student(student)
  if courses.empty?
    puts "This student is not enrolled in any courses."
  else
    puts "Courses for #{student.name}:"
    courses.each { |c| puts "- #{c}" }
  end
end

def find_students_by_course
  print "Enter course code: "
  code = gets.chomp
  course = Course.find_by_code(code)
  if course.nil?
    puts "Course not found."
    return
  end

  students = Enrollment.find_students_by_course(course)
  if students.empty?
    puts "No students enrolled in this course."
  else
    puts "Students enrolled in #{course.title}:"
    students.each { |s| puts "- #{s}" }
  end
end

# ---------------- Main Loop ----------------
loop do
  print_menu
  choice = gets.chomp.to_i

  case choice
  when 1 then create_student
  when 2 then list_students
  when 3 then create_course
  when 4 then list_courses
  when 5 then enroll_student
  when 6 then list_enrollments
  when 7 then find_courses_by_student
  when 8 then find_students_by_course
  when 9
    puts "Exiting... Goodbye!"
    break
  else
    puts "Invalid choice. Try again."
  end
end
