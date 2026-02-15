class AuthenticationController < ApplicationController
  # POST /auth/login
  def login
    user = User.find_by(email: params[:email])
    
    if user&.authenticate(params[:password])
      render json: { auth_token: user.auth_token, message: 'Login successful' }, status: :ok
    else
      render json: { error: 'Invalid credentials' }, status: :unauthorized
    end
  end

  # GET /auth/logout
  def logout
    render json: { message: 'Logout successful. Please discard your authentication token.' }, status: :ok
  end
end
