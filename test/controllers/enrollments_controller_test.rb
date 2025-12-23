require "test_helper"

class EnrollmentsControllerTest < ActionDispatch::IntegrationTest
  def setup
    @school = School.create!(
      name: "Test School",
      address: "123 Test St",
      phone: "123-456-7890",
      email: "test@school.com"
    )
    @school_admin = User.create!(
      name: "School Admin",
      email: "admin@school.com",
      password: "password123",
      role: "school_admin",
      school: @school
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
    @student = User.create!(
      name: "Student",
      email: "student@test.com",
      password: "password123",
      role: "student"
    )
  end

  test "student should create enrollment request" do
    sign_in @student
    assert_difference("Enrollment.count") do
      post enrollments_url, params: {
        enrollment: { batch_id: @batch.id }
      }
    end
    enrollment = Enrollment.last
    assert_equal "pending", enrollment.status
  end

  test "school admin should approve enrollment" do
    enrollment = Enrollment.create!(
      user: @student,
      batch: @batch,
      status: "pending"
    )
    sign_in @school_admin
    patch approve_enrollment_url(enrollment)
    enrollment.reload
    assert_equal "approved", enrollment.status
  end

  test "school admin should reject enrollment" do
    enrollment = Enrollment.create!(
      user: @student,
      batch: @batch,
      status: "pending"
    )
    sign_in @school_admin
    patch reject_enrollment_url(enrollment)
    enrollment.reload
    assert_equal "rejected", enrollment.status
  end
end

