require 'rails_helper'

RSpec.describe 'Authentication', type: :request do
  let!(:user) { create(:user) }
  let(:valid_credentials) { { email: user.email, password: 'password123' } }
  let(:invalid_credentials) { { email: user.email, password: 'wrong' } }

  # Test suite for POST /signup
  describe 'POST /signup' do
    context 'when valid request' do
      before { post '/signup', params: { name: 'John Doe', email: 'john@example.com', password: 'password123' } }

      it 'creates a new user' do
        expect(response).to have_http_status(201)
      end

      it 'returns success message' do
        expect(json['message']).to match(/Account created successfully/)
      end

      it 'returns an authentication token' do
        expect(json['auth_token']).not_to be_nil
      end
    end

    context 'when invalid request' do
      before { post '/signup', params: { name: '', email: '', password: '' } }

      it 'does not create a new user' do
        expect(response).to have_http_status(422)
      end
    end
  end

  # Test suite for POST /auth/login
  describe 'POST /auth/login' do
    context 'when valid credentials' do
      before { post '/auth/login', params: valid_credentials }

      it 'returns an authentication token' do
        expect(json['auth_token']).not_to be_nil
      end

      it 'returns success message' do
        expect(json['message']).to match(/Login successful/)
      end
    end

    context 'when invalid credentials' do
      before { post '/auth/login', params: invalid_credentials }

      it 'returns failure message' do
        expect(response).to have_http_status(401)
      end
    end
  end

  # Test suite for GET /auth/logout
  describe 'GET /auth/logout' do
    before { get '/auth/logout' }

    it 'returns success message' do
      expect(response).to have_http_status(200)
      expect(json['message']).to match(/Logout successful/)
    end
  end
end
