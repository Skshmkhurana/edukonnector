require "test_helper"

class UserFlowsTest < ActionDispatch::IntegrationTest
  def setup
    @school = School.create!(
      name: "Test School",
      address: "123 Test St",
      phone: "123-456-7890",
      email: "test@school.com"
    )
  end

  test "admin can create school and school admin" do
    admin = User.create!(
      name: "Admin",
      email: "admin@test.com",
      password: "password123",
      role: "admin"
    )

    sign_in admin

    # Create school
    post schools_url, params: {
      school: {
        name: "New School",
        address: "456 New St",
        phone: "987-654-3210",
        email: "new@school.com"
      }
    }
    assert_response :redirect
    school = School.last

    # Create school admin
    post users_url, params: {
      user: {
        name: "School Admin",
        email: "schooladmin@test.com",
        password: "password123",
        password_confirmation: "password123",
        role: "school_admin",
        school_id: school.id
      }
    }
    assert_response :redirect
    assert_equal school.id, User.last.school_id
  end

  test "school admin can create course and batch" do
    school_admin = User.create!(
      name: "School Admin",
      email: "admin@school.com",
      password: "password123",
      role: "school_admin",
      school: @school
    )

    sign_in school_admin

    # Create course
    post courses_url, params: {
      course: {
        name: "New Course",
        description: "Course Description",
        school_id: @school.id
      }
    }
    assert_response :redirect
    course = Course.last

    # Create batch
    post batches_url, params: {
      batch: {
        name: "New Batch",
        start_date: Date.today,
        end_date: Date.today + 30.days,
        course_id: course.id
      }
    }
    assert_response :redirect
    assert_equal course.id, Batch.last.course_id
  end

  test "student can request enrollment" do
    course = Course.create!(
      name: "Test Course",
      description: "Test Description",
      school: @school
    )
    batch = Batch.create!(
      name: "Test Batch",
      start_date: Date.today,
      end_date: Date.today + 30.days,
      course: course
    )
    student = User.create!(
      name: "Student",
      email: "student@test.com",
      password: "password123",
      role: "student"
    )

    sign_in student

    post enrollments_url, params: {
      enrollment: { batch_id: batch.id }
    }
    assert_response :redirect
    enrollment = Enrollment.last
    assert_equal "pending", enrollment.status
    assert_equal student.id, enrollment.user_id
  end
end

