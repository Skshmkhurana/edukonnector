class HomeController < ApplicationController
  def index
    if user_signed_in?
      case current_user.role
      when 'admin'
        redirect_to schools_path
      when 'school_admin'
        redirect_to courses_path
      when 'student'
        redirect_to batches_path
      end
    else
      redirect_to new_user_session_path
    end
  end
end

