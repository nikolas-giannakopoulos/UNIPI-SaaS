module Authenticable
  # Παίρνουμε το token από το Authorization header
  def http_token
    @http_token ||= if request.headers['Authorization'].present?
                      request.headers['Authorization'].split(' ').last
                    end
  end

  # Βρίσκουμε τον χρήστη από το token
  def current_user
    @current_user ||= User.find_by(auth_token: http_token) if http_token
  end

  # Έλεγχος αν ο χρήστης είναι logged in
  def authorize_request
    unless current_user
      render json: { message: 'Not Authorized' }, status: :unauthorized
    end
  end
end
