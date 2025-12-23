require "test_helper"

class CourseTest < ActiveSupport::TestCase
  def setup
    @school = School.create!(
      name: "Test School",
      address: "123 Test St",
      phone: "123-456-7890",
      email: "test@school.com"
    )
  end

  test "should be valid with valid attributes" do
    course = Course.new(
      name: "Test Course",
      description: "Test Description",
      school: @school
    )
    assert course.valid?
  end

  test "should require name" do
    course = Course.new(description: "Test Description", school: @school)
    assert_not course.valid?
  end

  test "should require description" do
    course = Course.new(name: "Test Course", school: @school)
    assert_not course.valid?
  end

  test "should belong to school" do
    course = Course.create!(
      name: "Test Course",
      description: "Test Description",
      school: @school
    )
    assert_equal @school, course.school
  end
end

