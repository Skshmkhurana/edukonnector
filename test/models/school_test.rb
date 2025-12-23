require "test_helper"

class SchoolTest < ActiveSupport::TestCase
  test "should be valid with valid attributes" do
    school = School.new(
      name: "Test School",
      address: "123 Test St",
      phone: "123-456-7890",
      email: "test@school.com"
    )
    assert school.valid?
  end

  test "should require name" do
    school = School.new(
      address: "123 Test St",
      phone: "123-456-7890",
      email: "test@school.com"
    )
    assert_not school.valid?
  end

  test "should require address" do
    school = School.new(
      name: "Test School",
      phone: "123-456-7890",
      email: "test@school.com"
    )
    assert_not school.valid?
  end

  test "should require valid email format" do
    school = School.new(
      name: "Test School",
      address: "123 Test St",
      phone: "123-456-7890",
      email: "invalid-email"
    )
    assert_not school.valid?
  end
end

