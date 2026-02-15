module Authenticable
  def http_token
    @http_token ||= if request.headers['Authorization'].present?
                      request.headers['Authorization'].split(' ').last
                    end
  end

  def current_user
    @current_user ||= User.find_by(auth_token: http_token) if http_token
  end

  # check if user is logged in before accessing protected routes
  def authorize_request
    unless current_user
      render json: { message: 'Not Authorized' }, status: :unauthorized
    end
  end
end
