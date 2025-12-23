class BatchesController < ApplicationController
  include ApiResponse

  before_action :authenticate_user!
  before_action :set_batch, only: [:show, :update, :destroy, :add_student, :classmates]
  load_and_authorize_resource

  # GET /batches
  def index
    @batches = if current_user.admin?
                 Batch.all
               elsif current_user.school_admin?
                 Batch.joins(:course).where(courses: { school_id: current_user.school_id })
               elsif current_user.student?
                 Batch.joins(:enrollments).where(enrollments: { user_id: current_user.id, status: 'approved' })
               else
                 Batch.all
               end

    respond_to do |format|
      format.html
      format.json { render_success(@batches) }
    end
  end

  # GET /batches/:id
  def show
    respond_to do |format|
      format.html
      format.json { render_success(@batch) }
    end
  end

  # GET /batches/new
  def new
    @batch = Batch.new
    @courses = current_user.school_admin? ? Course.where(school_id: current_user.school_id) : Course.all
  end

  # POST /batches
  def create
    @batch = Batch.new(batch_params)

    if @batch.save
      respond_to do |format|
        format.html { redirect_to @batch, notice: 'Batch was successfully created.' }
        format.json { render_success(@batch, status: :created, message: 'Batch created successfully') }
      end
    else
      @courses = current_user.school_admin? ? Course.where(school_id: current_user.school_id) : Course.all
      respond_to do |format|
        format.html { render :new, status: :unprocessable_entity }
        format.json { render_error(@batch.errors, message: 'Failed to create batch') }
      end
    end
  end

  # PATCH/PUT /batches/:id
  def update
    if @batch.update(batch_params)
      respond_to do |format|
        format.html { redirect_to @batch, notice: 'Batch was successfully updated.' }
        format.json { render_success(@batch, message: 'Batch updated successfully') }
      end
    else
      respond_to do |format|
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render_error(@batch.errors, message: 'Failed to update batch') }
      end
    end
  end

  # DELETE /batches/:id
  def destroy
    @batch.destroy
    respond_to do |format|
      format.html { redirect_to batches_path, notice: 'Batch was successfully deleted.' }
      format.json { render_success({}, message: 'Batch deleted successfully') }
    end
  end

  # POST /batches/:id/add_student
  def add_student
    student = User.find(params[:student_id])
    enrollment = @batch.enrollments.build(user: student, status: 'approved')

    if enrollment.save
      respond_to do |format|
        format.html { redirect_to @batch, notice: 'Student added successfully.' }
        format.json { render_success(enrollment, message: 'Student added successfully') }
      end
    else
      respond_to do |format|
        format.html { redirect_to @batch, alert: enrollment.errors.full_messages.join(', ') }
        format.json { render_error(enrollment.errors, message: 'Failed to add student') }
      end
    end
  end

  # GET /batches/:id/classmates
  def classmates
    authorize! :read_classmates, @batch
    @classmates = @batch.students.includes(:enrollments)
    classmates_data = @classmates.map do |student|
      {
        id: student.id,
        name: student.name,
        email: student.email,
        enrollments: student.enrollments.where(batch_id: @batch.id).map do |enrollment|
          {
            status: enrollment.status,
            created_at: enrollment.created_at
          }
        end
      }
    end

    respond_to do |format|
      format.html
      format.json { render_success(classmates_data) }
    end
  end

  # GET /batches/:id/edit
  def edit
    @batch = Batch.find(params[:id])
    @courses = current_user.school_admin? ? Course.where(school_id: current_user.school_id) : Course.all
  end

  private

  def set_batch
    @batch = Batch.find(params[:id])
  end

  def batch_params
    params.require(:batch).permit(:name, :start_date, :end_date, :course_id)
  end
end

