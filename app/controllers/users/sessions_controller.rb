class Users::SessionsController < Devise::SessionsController
  include ApiResponse

  respond_to :json

  private

  def respond_with(resource, _opts = {})
    render_success({
      user: resource,
      message: 'Signed in successfully'
    })
  end

  def respond_to_on_destroy
    render_success({}, message: 'Signed out successfully')
  end
end

