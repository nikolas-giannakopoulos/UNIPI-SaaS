require 'rails_helper'

RSpec.configure do |config|
  config.openapi_root = Rails.root.join('swagger').to_s

  config.openapi_specs = {
    'v1/swagger.yaml' => {
      openapi: '3.0.1',
      info: {
        title: 'Todo List API',
        version: 'v1',
        description: 'REST API για διαχείριση λίστας εκκρεμοτήτων (todo list) με authentication'
      },
      paths: {},
      servers: [
        { url: 'http://localhost:3000' }
      ],
      components: {
        securitySchemes: {
          Authorization: {
            type: :apiKey,
            name: 'Authorization',
            in: :header
          }
        }
      }
    }
  }

  config.openapi_format = :yaml
end
