class EnrollmentsController < ApplicationController
  include ApiResponse

  before_action :authenticate_user!
  before_action :set_enrollment, only: [:show, :approve, :reject, :destroy]
  load_and_authorize_resource

  # GET /enrollments
  def index
    @enrollments = if current_user.admin?
                     Enrollment.all
                   elsif current_user.school_admin?
                     Enrollment.joins(batch: :course).where(courses: { school_id: current_user.school_id })
                   elsif current_user.student?
                     Enrollment.where(user_id: current_user.id)
                   else
                     Enrollment.none
                   end

    respond_to do |format|
      format.html
      format.json { render_success(@enrollments) }
    end
  end

  # GET /enrollments/:id
  def show
    respond_to do |format|
      format.html
      format.json { render_success(@enrollment) }
    end
  end

  # POST /enrollments
  def create
    @enrollment = Enrollment.new(enrollment_params)
    @enrollment.user_id = current_user.id if current_user.student?
    @enrollment.status = 'pending' if current_user.student?

    if @enrollment.save
      respond_to do |format|
        format.html { redirect_to @enrollment.batch, notice: 'Enrollment request submitted successfully.' }
        format.json { render_success(@enrollment, status: :created, message: 'Enrollment request submitted successfully') }
      end
    else
      respond_to do |format|
        format.html { redirect_to batches_path, alert: @enrollment.errors.full_messages.join(', ') }
        format.json { render_error(@enrollment.errors, message: 'Failed to create enrollment request') }
      end
    end
  end

  # PATCH /enrollments/:id/approve
  def approve
    authorize! :approve, @enrollment
    if @enrollment.update(status: 'approved')
      respond_to do |format|
        format.html { redirect_to enrollments_path, notice: 'Enrollment approved successfully.' }
        format.json { render_success(@enrollment, message: 'Enrollment approved successfully') }
      end
    else
      respond_to do |format|
        format.html { redirect_to enrollments_path, alert: 'Failed to approve enrollment.' }
        format.json { render_error(@enrollment.errors, message: 'Failed to approve enrollment') }
      end
    end
  end

  # PATCH /enrollments/:id/reject
  def reject
    authorize! :reject, @enrollment
    if @enrollment.update(status: 'rejected')
      respond_to do |format|
        format.html { redirect_to enrollments_path, notice: 'Enrollment rejected successfully.' }
        format.json { render_success(@enrollment, message: 'Enrollment rejected successfully') }
      end
    else
      respond_to do |format|
        format.html { redirect_to enrollments_path, alert: 'Failed to reject enrollment.' }
        format.json { render_error(@enrollment.errors, message: 'Failed to reject enrollment') }
      end
    end
  end

  # DELETE /enrollments/:id
  def destroy
    @enrollment.destroy
    respond_to do |format|
      format.html { redirect_to enrollments_path, notice: 'Enrollment was successfully deleted.' }
      format.json { render_success({}, message: 'Enrollment deleted successfully') }
    end
  end

  private

  def set_enrollment
    @enrollment = Enrollment.find(params[:id])
  end

  def enrollment_params
    params.require(:enrollment).permit(:batch_id, :user_id, :status)
  end
end

