class Course
  attr_accessor :title, :code
  @@courses = []

  def initialize(title, code)
    @title = title
    raise "Course code already exists." if @@courses.any? { |c| c.code == code }

    @code = code
    @@courses << self
  end

  def self.all
    @@courses
  end

  def self.find_by_code(code)
    @@courses.find { |c| c.code == code }
  end

  def to_s
    "#{title} (#{code})"
  end
end
