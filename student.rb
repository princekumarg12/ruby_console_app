class Student
  attr_accessor :name, :email
  @@students = []

  def initialize(name, email)
    @name = name
    raise "Invalid email format." unless email.match?(/\A[^@\s]+@[^@\s]+\z/)
    raise "Email already exists." if @@students.any? { |s| s.email == email }

    @email = email
    @@students << self
  end

  def self.all
    @@students
  end

  def self.find_by_email(email)
    @@students.find { |s| s.email == email }
  end

  def to_s
    "#{name} (#{email})"
  end
end
