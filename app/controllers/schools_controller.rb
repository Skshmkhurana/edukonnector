class SchoolsController < ApplicationController
  include ApiResponse

  before_action :authenticate_user!
  before_action :set_school, only: [:show, :update, :destroy]
  load_and_authorize_resource

  # GET /schools
  def index
    @schools = School.all
    respond_to do |format|
      format.html
      format.json { render_success(@schools) }
    end
  end

  # GET /schools/:id
  def show
    respond_to do |format|
      format.html
      format.json { render_success(@school) }
    end
  end

  # GET /schools/new
  def new
    @school = School.new
  end

  # POST /schools
  def create
    @school = School.new(school_params)

    if @school.save
      respond_to do |format|
        format.html { redirect_to @school, notice: 'School was successfully created.' }
        format.json { render_success(@school, status: :created, message: 'School created successfully') }
      end
    else
      respond_to do |format|
        format.html { render :new, status: :unprocessable_entity }
        format.json { render_error(@school.errors, message: 'Failed to create school') }
      end
    end
  end

  # PATCH/PUT /schools/:id
  def update
    if @school.update(school_params)
      respond_to do |format|
        format.html { redirect_to @school, notice: 'School was successfully updated.' }
        format.json { render_success(@school, message: 'School updated successfully') }
      end
    else
      respond_to do |format|
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render_error(@school.errors, message: 'Failed to update school') }
      end
    end
  end

  # DELETE /schools/:id
  def destroy
    @school.destroy
    respond_to do |format|
      format.html { redirect_to schools_path, notice: 'School was successfully deleted.' }
      format.json { render_success({}, message: 'School deleted successfully') }
    end
  end

  # GET /schools/:id/edit
  def edit
    @school = School.find(params[:id])
  end

  private

  def set_school
    @school = School.find(params[:id])
  end

  def school_params
    params.require(:school).permit(:name, :address, :phone, :email)
  end
end

