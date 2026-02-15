require 'swagger_helper'

RSpec.describe 'Authentication', type: :request do
  path '/signup' do
    post 'Signup - create new user' do
      tags 'Authentication'
      consumes 'application/json'
      produces 'application/json'

      parameter name: :user, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string, example: 'Nikolas' },
          email: { type: :string, example: 'nikolas@example.com' },
          password: { type: :string, example: '123456' }
        },
        required: %w[name email password]
      }

      response '201', 'user created' do
        schema type: :object,
          properties: {
            message: { type: :string },
            auth_token: { type: :string }
          }

        let(:user) { { name: 'Test User', email: 'test@mail.com', password: 'password123' } }
        run_test!
      end

      response '422', 'invalid request' do
        let(:user) { { name: '', email: '', password: '' } }
        run_test!
      end
    end
  end

  path '/auth/login' do
    post 'Login - get auth token' do
      tags 'Authentication'
      consumes 'application/json'
      produces 'application/json'

      parameter name: :credentials, in: :body, schema: {
        type: :object,
        properties: {
          email: { type: :string, example: 'nikolas@example.com' },
          password: { type: :string, example: '123456' }
        },
        required: %w[email password]
      }

      response '200', 'login successful' do
        schema type: :object,
          properties: {
            auth_token: { type: :string },
            message: { type: :string }
          }

        let!(:existing_user) { create(:user, email: 'login@test.com', password: 'password123') }
        let(:credentials) { { email: 'login@test.com', password: 'password123' } }
        run_test!
      end

      response '401', 'invalid credentials' do
        let(:credentials) { { email: 'wrong@test.com', password: 'wrong' } }
        run_test!
      end
    end
  end

  path '/auth/logout' do
    get 'Logout' do
      tags 'Authentication'
      produces 'application/json'

      response '200', 'logout successful' do
        schema type: :object,
          properties: {
            message: { type: :string }
          }
        run_test!
      end
    end
  end
end
