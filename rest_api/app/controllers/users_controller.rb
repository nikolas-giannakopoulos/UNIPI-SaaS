class UsersController < ApplicationController
  # POST /signup
  # Εγγραφή νέου χρήστη - επιστρέφει token αυτόματα
  def create
    user = User.create!(user_params)
    # Επιστρέφουμε το token που δημιουργήθηκε αυτόματα
    response = { message: 'Account created successfully', auth_token: user.auth_token }
    render json: response, status: :created
  end

  private

  def user_params
    # Επιτρέπουμε name, email, password
    params.permit(:name, :email, :password, :password_confirmation)
  end
end
