require "test_helper"

class EnrollmentTest < ActiveSupport::TestCase
  def setup
    @school = School.create!(
      name: "Test School",
      address: "123 Test St",
      phone: "123-456-7890",
      email: "test@school.com"
    )
    @course = Course.create!(
      name: "Test Course",
      description: "Test Description",
      school: @school
    )
    @batch = Batch.create!(
      name: "Test Batch",
      start_date: Date.today,
      end_date: Date.today + 30.days,
      course: @course
    )
    @user = User.create!(
      name: "Test User",
      email: "test@example.com",
      password: "password123",
      role: "student"
    )
  end

  test "should be valid with valid attributes" do
    enrollment = Enrollment.new(
      user: @user,
      batch: @batch,
      status: "pending"
    )
    assert enrollment.valid?
  end

  test "should require unique user-batch combination" do
    Enrollment.create!(user: @user, batch: @batch, status: "pending")
    duplicate = Enrollment.new(user: @user, batch: @batch, status: "approved")
    assert_not duplicate.valid?
  end

  test "should have valid status" do
    enrollment = Enrollment.new(
      user: @user,
      batch: @batch,
      status: "invalid_status"
    )
    assert_not enrollment.valid?
  end
end

