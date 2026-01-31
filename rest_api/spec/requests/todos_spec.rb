require 'rails_helper'

RSpec.configure do |config|
  config.include RequestSpecHelper, type: :request
end

RSpec.describe 'Todos API', type: :request do
  # Initialize test data
  let!(:user) { create(:user) }
  let!(:todos) { create_list(:todo, 10, created_by_id: user.id) }
  let(:todo_id) { todos.first.id }
  let(:headers) { { 'Authorization' => user.auth_token } }

  # Test suite for GET /todos
  describe 'GET /todos' do
    context 'when authorized' do
      before { get '/todos', headers: headers }

      it 'returns todos' do
        expect(json).not_to be_empty
        expect(json.size).to eq(10)
      end

      it 'returns status code 200' do
        expect(response).to have_http_status(200)
      end
    end

    context 'when not authorized' do
      before { get '/todos' }

      it 'returns status code 401' do
        expect(response).to have_http_status(401)
      end
    end
  end

  # Test suite for GET /todos/:id
  describe 'GET /todos/:id' do
    before { get "/todos/#{todo_id}", headers: headers }

    context 'when todo exists' do
      it 'returns status code 200' do
        expect(response).to have_http_status(200)
      end

      it 'returns the todo' do
        expect(json).not_to be_empty
        expect(json['id']).to eq(todo_id)
      end
    end

    context 'when todo does not exist' do
      let(:todo_id) { 0 }

      it 'returns status code 404' do
        expect(response).to have_http_status(404)
      end
    end
  end

  # Test suite for POST /todos
  describe 'POST /todos' do
    let(:valid_attributes) { { title: 'Learn Rails' } }

    context 'when request valid' do
      before { post '/todos', params: valid_attributes, headers: headers }

      it 'creates a todo' do
        expect(json['title']).to eq('Learn Rails')
      end

      it 'returns status code 201' do
        expect(response).to have_http_status(201)
      end
    end

    context 'when request invalid' do
      before { post '/todos', params: { title: '' }, headers: headers }

      it 'returns status code 422' do
        expect(response).to have_http_status(422)
      end
    end

    context 'when not authorized' do
      before { post '/todos', params: valid_attributes }

      it 'returns status code 401' do
        expect(response).to have_http_status(401)
      end
    end
  end

  # Test suite for PUT /todos/:id
  describe 'PUT /todos/:id' do
    let(:valid_attributes) { { title: 'Updated title' } }

    before { put "/todos/#{todo_id}", params: valid_attributes, headers: headers }

    context 'when todo exists' do
      it 'returns status code 200' do
        expect(response).to have_http_status(200)
      end

      it 'updates the todo' do
        updated_todo = Todo.find(todo_id)
        expect(updated_todo.title).to match(/Updated title/)
      end
    end
  end

  # Test suite for DELETE /todos/:id
  describe 'DELETE /todos/:id' do
    before { delete "/todos/#{todo_id}", headers: headers }

    it 'returns status code 204' do
      expect(response).to have_http_status(204)
    end

    it 'deletes the todo' do
      expect(Todo.find_by(id: todo_id)).to be_nil
    end
  end
end
