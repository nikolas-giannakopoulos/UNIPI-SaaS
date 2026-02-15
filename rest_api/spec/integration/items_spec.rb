require 'swagger_helper'

RSpec.describe 'Todo Items API', type: :request do
  let!(:user) { create(:user) }
  let(:auth_token) { user.auth_token }
  let(:Authorization) { auth_token }
  let!(:todo) { create(:todo, created_by_id: user.id) }
  let(:todo_id) { todo.id }

  path '/todos/{todo_id}/items' do
    parameter name: :todo_id, in: :path, type: :integer, description: 'Todo ID'

    post 'Create a todo item' do
      tags 'Todo Items'
      consumes 'application/json'
      produces 'application/json'
      security [{ Authorization: [] }]

      parameter name: :item, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string, example: 'Buy milk' },
          done: { type: :boolean, example: false }
        },
        required: ['name']
      }

      response '201', 'item created' do
        schema type: :object,
          properties: {
            id: { type: :integer },
            name: { type: :string },
            done: { type: :boolean },
            todo_id: { type: :integer },
            created_at: { type: :string, format: 'date-time' },
            updated_at: { type: :string, format: 'date-time' }
          }

        let(:item) { { name: 'New item', done: false } }
        run_test!
      end

      response '422', 'invalid request' do
        let(:item) { { name: '' } }
        run_test!
      end
    end
  end

  path '/todos/{todo_id}/items/{id}' do
    parameter name: :todo_id, in: :path, type: :integer, description: 'Todo ID'
    parameter name: :id, in: :path, type: :integer, description: 'Item ID'

    get 'Get a todo item' do
      tags 'Todo Items'
      produces 'application/json'
      security [{ Authorization: [] }]

      response '200', 'item found' do
        schema type: :object,
          properties: {
            id: { type: :integer },
            name: { type: :string },
            done: { type: :boolean },
            todo_id: { type: :integer },
            created_at: { type: :string, format: 'date-time' },
            updated_at: { type: :string, format: 'date-time' }
          }

        let(:id) { create(:item, todo_id: todo.id).id }
        run_test!
      end

      response '404', 'item not found' do
        let(:id) { 999 }
        run_test!
      end
    end

    put 'Update a todo item' do
      tags 'Todo Items'
      consumes 'application/json'
      produces 'application/json'
      security [{ Authorization: [] }]

      parameter name: :item, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string, example: 'Updated item' },
          done: { type: :boolean, example: true }
        }
      }

      response '200', 'item updated' do
        let(:id) { create(:item, todo_id: todo.id).id }
        let(:item) { { name: 'Updated', done: true } }
        run_test!
      end
    end

    delete 'Delete a todo item' do
      tags 'Todo Items'
      security [{ Authorization: [] }]

      response '204', 'item deleted' do
        let(:id) { create(:item, todo_id: todo.id).id }
        run_test!
      end
    end
  end
end
