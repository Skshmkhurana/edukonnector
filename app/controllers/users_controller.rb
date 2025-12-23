class UsersController < ApplicationController
  include ApiResponse

  before_action :authenticate_user!
  before_action :set_user, only: [:show, :update, :destroy]
  load_and_authorize_resource

  # GET /users
  def index
    @users = if current_user.admin?
               User.all
             elsif current_user.school_admin?
               User.where(school_id: current_user.school_id)
             else
               User.where(id: current_user.id)
             end

    respond_to do |format|
      format.html
      format.json { render_success(@users) }
    end
  end

  # GET /users/:id
  def show
    respond_to do |format|
      format.html
      format.json { render_success(@user) }
    end
  end

  # GET /users/:id/progress
  def progress
    @user = User.find(params[:id])
    authorize! :read_progress, @user
    progress_data = {
      user: {
        id: @user.id,
        name: @user.name,
        email: @user.email
      },
      enrollments: @user.enrollments.approved.includes(:batch).map do |enrollment|
        {
          batch_name: enrollment.batch.name,
          course_name: enrollment.batch.course.name,
          status: enrollment.status,
          start_date: enrollment.batch.start_date,
          end_date: enrollment.batch.end_date
        }
      end
    }

    respond_to do |format|
      format.html
      format.json { render_success(progress_data) }
    end
  end

  # PATCH/PUT /users/:id
  def update
    if @user.update(user_params)
      respond_to do |format|
        format.html { redirect_to @user, notice: 'User was successfully updated.' }
        format.json { render_success(@user, message: 'User updated successfully') }
      end
    else
      respond_to do |format|
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render_error(@user.errors, message: 'Failed to update user') }
      end
    end
  end

  # DELETE /users/:id
  def destroy
    @user.destroy
    respond_to do |format|
      format.html { redirect_to users_path, notice: 'User was successfully deleted.' }
      format.json { render_success({}, message: 'User deleted successfully') }
    end
  end

  # GET /users/:id/edit
  def edit
    @user = User.find(params[:id])
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    permitted = [:name, :email]
    permitted << :role if current_user.admin?
    permitted << :school_id if current_user.admin?
    params.require(:user).permit(permitted)
  end
end

