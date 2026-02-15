class UsersController < ApplicationController
  # POST /signup
  def create
    user = User.create!(user_params)
    response = { message: 'Account created successfully', auth_token: user.auth_token }
    render json: response, status: :created
  end

  private

  def user_params
    params.permit(:name, :email, :password, :password_confirmation)
  end
end
