require 'swagger_helper'

RSpec.describe 'Todos API', type: :request do
  let!(:user) { create(:user) }
  let(:auth_token) { user.auth_token }
  let(:Authorization) { auth_token }

  path '/todos' do
    get 'List all todos' do
      tags 'Todos'
      produces 'application/json'
      security [{ Authorization: [] }]

      response '200', 'returns list of todos' do
        schema type: :array,
          items: {
            type: :object,
            properties: {
              id: { type: :integer },
              title: { type: :string },
              created_by_id: { type: :integer },
              created_at: { type: :string, format: 'date-time' },
              updated_at: { type: :string, format: 'date-time' },
              items: {
                type: :array,
                items: {
                  type: :object,
                  properties: {
                    id: { type: :integer },
                    name: { type: :string },
                    done: { type: :boolean },
                    todo_id: { type: :integer },
                    created_at: { type: :string, format: 'date-time' },
                    updated_at: { type: :string, format: 'date-time' }
                  }
                }
              }
            }
          }

        before { create_list(:todo, 3, created_by_id: user.id) }
        run_test!
      end

      response '401', 'not authorized' do
        let(:Authorization) { nil }
        run_test!
      end
    end

    post 'Create a todo' do
      tags 'Todos'
      consumes 'application/json'
      produces 'application/json'
      security [{ Authorization: [] }]

      parameter name: :todo, in: :body, schema: {
        type: :object,
        properties: {
          title: { type: :string, example: 'Shopping list' }
        },
        required: ['title']
      }

      response '201', 'todo created' do
        schema type: :object,
          properties: {
            id: { type: :integer },
            title: { type: :string },
            created_by_id: { type: :integer },
            created_at: { type: :string, format: 'date-time' },
            updated_at: { type: :string, format: 'date-time' }
          }

        let(:todo) { { title: 'My new todo' } }
        run_test!
      end

      response '422', 'validation failed' do
        let(:todo) { { title: '' } }
        run_test!
      end
    end
  end

  path '/todos/{id}' do
    parameter name: :id, in: :path, type: :integer, description: 'Todo ID'

    get 'Get a todo' do
      tags 'Todos'
      produces 'application/json'
      security [{ Authorization: [] }]

      response '200', 'todo found' do
        schema type: :object,
          properties: {
            id: { type: :integer },
            title: { type: :string },
            created_by_id: { type: :integer },
            created_at: { type: :string, format: 'date-time' },
            updated_at: { type: :string, format: 'date-time' },
            items: { type: :array }
          }

        let(:id) { create(:todo, created_by_id: user.id).id }
        run_test!
      end

      response '404', 'todo not found' do
        let(:id) { 999 }
        run_test!
      end
    end

    put 'Update a todo' do
      tags 'Todos'
      consumes 'application/json'
      produces 'application/json'
      security [{ Authorization: [] }]

      parameter name: :todo, in: :body, schema: {
        type: :object,
        properties: {
          title: { type: :string, example: 'Updated title' }
        }
      }

      response '200', 'todo updated' do
        let(:id) { create(:todo, created_by_id: user.id).id }
        let(:todo) { { title: 'Updated title' } }
        run_test!
      end
    end

    delete 'Delete a todo and its items' do
      tags 'Todos'
      security [{ Authorization: [] }]

      response '204', 'todo deleted' do
        let(:id) { create(:todo, created_by_id: user.id).id }
        run_test!
      end
    end
  end
end
