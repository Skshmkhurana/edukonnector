class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  include CanCan::ControllerAdditions

  # Handle authorization errors
  rescue_from CanCan::AccessDenied do |exception|
    respond_to do |format|
      format.html { redirect_to root_path, alert: exception.message }
      format.json { render json: { error: exception.message }, status: :forbidden }
    end
  end

  # Handle record not found errors
  rescue_from ActiveRecord::RecordNotFound do |exception|
    respond_to do |format|
      format.html { redirect_to root_path, alert: 'Record not found' }
      format.json { render json: { error: 'Record not found' }, status: :not_found }
    end
  end

  protected

  def authenticate_user!
    unless user_signed_in?
      respond_to do |format|
        format.html { redirect_to new_user_session_path, alert: 'Please sign in' }
        format.json { render json: { error: 'Authentication required' }, status: :unauthorized }
      end
    end
  end
end
