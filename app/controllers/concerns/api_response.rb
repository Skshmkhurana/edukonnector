module ApiResponse
  extend ActiveSupport::Concern

  def render_success(data, status: :ok, message: nil)
    response = { success: true, data: data }
    response[:message] = message if message
    render json: response, status: status
  end

  def render_error(errors, status: :unprocessable_entity, message: nil)
    error_message = message || 'An error occurred'
    error_data = errors.is_a?(String) ? { base: [errors] } : errors

    render json: {
      success: false,
      error: error_message,
      errors: error_data
    }, status: status
  end
end

