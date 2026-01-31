class AuthenticationController < ApplicationController
  # POST /auth/login
  # Σύνδεση χρήστη - επιστροφή του token
  def login
    user = User.find_by(email: params[:email])
    
    if user&.authenticate(params[:password])
      # Επιστρέφουμε το token του χρήστη
      render json: { auth_token: user.auth_token, message: 'Login successful' }, status: :ok
    else
      # Λάθος credentials
      render json: { error: 'Invalid credentials' }, status: :unauthorized
    end
  end

  # GET /auth/logout
  # Logout - το token διαγράφεται στο frontend
  def logout
    # Απλά ενημερώνουμε τον client να πετάξει το token
    render json: { message: 'Logout successful. Please discard your authentication token.' }, status: :ok
  end
end
