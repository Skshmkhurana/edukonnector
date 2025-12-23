require "test_helper"

class BatchTest < ActiveSupport::TestCase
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
  end

  test "should be valid with valid attributes" do
    batch = Batch.new(
      name: "Test Batch",
      start_date: Date.today,
      end_date: Date.today + 30.days,
      course: @course
    )
    assert batch.valid?
  end

  test "should require name" do
    batch = Batch.new(
      start_date: Date.today,
      end_date: Date.today + 30.days,
      course: @course
    )
    assert_not batch.valid?
  end

  test "should require end_date after start_date" do
    batch = Batch.new(
      name: "Test Batch",
      start_date: Date.today,
      end_date: Date.today - 1.day,
      course: @course
    )
    assert_not batch.valid?
  end

  test "active? should return true for active batch" do
    batch = Batch.create!(
      name: "Active Batch",
      start_date: Date.today - 10.days,
      end_date: Date.today + 10.days,
      course: @course
    )
    assert batch.active?
  end
end

