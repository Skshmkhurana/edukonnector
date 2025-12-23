require "test_helper"

class SchoolsControllerTest < ActionDispatch::IntegrationTest
  def setup
    @admin = User.create!(
      name: "Admin",
      email: "admin@test.com",
      password: "password123",
      role: "admin"
    )
    @school = School.create!(
      name: "Test School",
      address: "123 Test St",
      phone: "123-456-7890",
      email: "test@school.com"
    )
  end

  test "should get index" do
    sign_in @admin
    get schools_url
    assert_response :success
  end

  test "should get show" do
    sign_in @admin
    get school_url(@school)
    assert_response :success
  end

  test "should create school" do
    sign_in @admin
    assert_difference("School.count") do
      post schools_url, params: {
        school: {
          name: "New School",
          address: "456 New St",
          phone: "987-654-3210",
          email: "new@school.com"
        }
      }
    end
    assert_redirected_to school_path(School.last)
  end

  test "should update school" do
    sign_in @admin
    patch school_url(@school), params: {
      school: { name: "Updated School" }
    }
    assert_redirected_to school_path(@school)
    @school.reload
    assert_equal "Updated School", @school.name
  end

  test "should destroy school" do
    sign_in @admin
    assert_difference("School.count", -1) do
      delete school_url(@school)
    end
    assert_redirected_to schools_path
  end
end

