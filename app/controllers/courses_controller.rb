class CoursesController < ApplicationController
  include ApiResponse

  before_action :authenticate_user!
  before_action :set_course, only: [:show, :update, :destroy]
  load_and_authorize_resource

  # GET /courses
  def index
    @courses = if current_user.admin?
                 Course.all
               elsif current_user.school_admin?
                 Course.where(school_id: current_user.school_id)
               else
                 Course.all
               end

    respond_to do |format|
      format.html
      format.json { render_success(@courses) }
    end
  end

  # GET /courses/:id
  def show
    respond_to do |format|
      format.html
      format.json { render_success(@course) }
    end
  end

  # GET /courses/new
  def new
    @course = Course.new
    @course.school_id = current_user.school_id if current_user.school_admin?
  end

  # POST /courses
  def create
    @course = Course.new(course_params)
    @course.school_id = current_user.school_id if current_user.school_admin?

    if @course.save
      respond_to do |format|
        format.html { redirect_to @course, notice: 'Course was successfully created.' }
        format.json { render_success(@course, status: :created, message: 'Course created successfully') }
      end
    else
      respond_to do |format|
        format.html { render :new, status: :unprocessable_entity }
        format.json { render_error(@course.errors, message: 'Failed to create course') }
      end
    end
  end

  # PATCH/PUT /courses/:id
  def update
    if @course.update(course_params)
      respond_to do |format|
        format.html { redirect_to @course, notice: 'Course was successfully updated.' }
        format.json { render_success(@course, message: 'Course updated successfully') }
      end
    else
      respond_to do |format|
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render_error(@course.errors, message: 'Failed to update course') }
      end
    end
  end

  # DELETE /courses/:id
  def destroy
    @course.destroy
    respond_to do |format|
      format.html { redirect_to courses_path, notice: 'Course was successfully deleted.' }
      format.json { render_success({}, message: 'Course deleted successfully') }
    end
  end

  # GET /courses/:id/edit
  def edit
    @course = Course.find(params[:id])
  end

  private

  def set_course
    @course = Course.find(params[:id])
  end

  def course_params
    params.require(:course).permit(:name, :description, :school_id)
  end
end

