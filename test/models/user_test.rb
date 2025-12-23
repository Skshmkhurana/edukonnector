require "test_helper"

class UserTest < ActiveSupport::TestCase
  def setup
    @school = School.create!(
      name: "Test School",
      address: "123 Test St",
      phone: "123-456-7890",
      email: "test@school.com"
    )
  end

  test "should be valid with valid attributes" do
    user = User.new(
      name: "Test User",
      email: "test@example.com",
      password: "password123",
      password_confirmation: "password123",
      role: "student"
    )
    assert user.valid?
  end

  test "should require name" do
    user = User.new(email: "test@example.com", password: "password123")
    assert_not user.valid?
    assert_includes user.errors[:name], "can't be blank"
  end

  test "should require email" do
    user = User.new(name: "Test User", password: "password123")
    assert_not user.valid?
  end

  test "should require unique email" do
    User.create!(
      name: "User 1",
      email: "test@example.com",
      password: "password123",
      role: "student"
    )
    user2 = User.new(
      name: "User 2",
      email: "test@example.com",
      password: "password123"
    )
    assert_not user2.valid?
  end

  test "should have valid role" do
    user = User.new(
      name: "Test User",
      email: "test@example.com",
      password: "password123",
      role: "invalid_role"
    )
    assert_not user.valid?
  end

  test "admin? should return true for admin role" do
    user = User.new(role: "admin")
    assert user.admin?
  end

  test "school_admin? should return true for school_admin role" do
    user = User.new(role: "school_admin")
    assert user.school_admin?
  end

  test "student? should return true for student role" do
    user = User.new(role: "student")
    assert user.student?
  end
end

