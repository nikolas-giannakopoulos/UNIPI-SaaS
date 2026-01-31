require 'rails_helper'

RSpec.configure do |config|
  config.include RequestSpecHelper, type: :request
end

RSpec.describe 'Items API', type: :request do
  let!(:user) { create(:user) }
  let!(:todo) { create(:todo, created_by_id: user.id) }
  let!(:items) { create_list(:item, 20, todo_id: todo.id) }
  let(:todo_id) { todo.id }
  let(:id) { items.first.id }
  let(:headers) { { 'Authorization' => user.auth_token } }

  # Test suite for GET /todos/:todo_id/items/:id
  describe 'GET /todos/:todo_id/items/:id' do
    before { get "/todos/#{todo_id}/items/#{id}", headers: headers }

    context 'when item exists' do
      it 'returns status code 200' do
        expect(response).to have_http_status(200)
      end

      it 'returns the item' do
        expect(json['id']).to eq(id)
      end
    end

    context 'when item does not exist' do
      let(:id) { 0 }

      it 'returns status code 404' do
        expect(response).to have_http_status(404)
      end
    end
  end

  # Test suite for POST /todos/:todo_id/items
  describe 'POST /todos/:todo_id/items' do
    let(:valid_attributes) { { name: 'Visit dentist', done: false } }

    context 'when request valid' do
      before { post "/todos/#{todo_id}/items", params: valid_attributes, headers: headers }

      it 'creates an item' do
        expect(json['name']).to eq('Visit dentist')
      end

      it 'returns status code 201' do
        expect(response).to have_http_status(201)
      end
    end

    context 'when request invalid' do
      before { post "/todos/#{todo_id}/items", params: { name: '' }, headers: headers }

      it 'returns status code 422' do
        expect(response).to have_http_status(422)
      end
    end

    context 'when not authorized' do
      before { post "/todos/#{todo_id}/items", params: valid_attributes }

      it 'returns status code 401' do
        expect(response).to have_http_status(401)
      end
    end
  end

  # Test suite for PUT /todos/:todo_id/items/:id
  describe 'PUT /todos/:todo_id/items/:id' do
    let(:valid_attributes) { { name: 'Mozart', done: true } }

    before { put "/todos/#{todo_id}/items/#{id}", params: valid_attributes, headers: headers }

    context 'when item exists' do
      it 'returns status code 200' do
        expect(response).to have_http_status(200)
      end

      it 'updates the item' do
        updated_item = Item.find(id)
        expect(updated_item.name).to match(/Mozart/)
        expect(updated_item.done).to eq(true)
      end
    end
  end

  # Test suite for DELETE /todos/:todo_id/items/:id
  describe 'DELETE /todos/:todo_id/items/:id' do
    before { delete "/todos/#{todo_id}/items/#{id}", headers: headers }

    it 'returns status code 204' do
      expect(response).to have_http_status(204)
    end

    it 'deletes the item' do
      expect(Item.find_by(id: id)).to be_nil
    end
  end
end
