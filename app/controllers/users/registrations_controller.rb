class Users::RegistrationsController < Devise::RegistrationsController
  include ApiResponse

  respond_to :json

  before_action :configure_sign_up_params, only: [:create]

  protected

  def configure_sign_up_params
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name, :role, :school_id])
  end

  def respond_with(resource, _opts = {})
    if resource.persisted?
      render_success({
        user: resource,
        message: 'Signed up successfully'
      }, status: :created)
    else
      render_error(resource.errors, message: 'Failed to sign up')
    end
  end
end

