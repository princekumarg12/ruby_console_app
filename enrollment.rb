class Enrollment
  attr_reader :student, :course
  @@enrollments = []

  def initialize(student, course)
    raise "Duplicate enrollment not allowed." if @@enrollments.any? { |e| e.student == student && e.course == course }

    @student = student
    @course = course
    @@enrollments << self
  end

  def self.all
    @@enrollments
  end

  def self.find_courses_by_student(student)
    @@enrollments.select { |e| e.student == student }.map(&:course)
  end

  def self.find_students_by_course(course)
    @@enrollments.select { |e| e.course == course }.map(&:student)
  end

  def to_s
    "#{student.name} enrolled in #{course.title}"
  end
end
