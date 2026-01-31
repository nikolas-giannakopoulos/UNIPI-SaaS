module ExceptionHandler
  # Concern για centralized error handling
  extend ActiveSupport::Concern

  # Custom error classes
  class AuthenticationError < StandardError; end
  class MissingToken < StandardError; end
  class InvalidToken < StandardError; end

  included do
    # Ορίζουμε custom handlers για διάφορα errors
    rescue_from ActiveRecord::RecordInvalid, with: :four_twenty_two
    rescue_from ExceptionHandler::AuthenticationError, with: :unauthorized_request
    rescue_from ExceptionHandler::MissingToken, with: :four_twenty_two
    rescue_from ExceptionHandler::InvalidToken, with: :four_twenty_two

    # Χειριζόμαστε το RecordNotFound error
    rescue_from ActiveRecord::RecordNotFound do |e|
      render json: { message: e.message }, status: :not_found
    end
  end

  private

  # JSON response με μήνυμα - Status 422 (unprocessable entity)
  def four_twenty_two(e)
    render json: { message: e.message }, status: :unprocessable_entity
  end

  # JSON response με μήνυμα - Status 401 (Unauthorized)
  def unauthorized_request(e)
    render json: { message: e.message }, status: :unauthorized
  end
end
