# frozen_string_literal: true

# Omniauth configuration
Rails.application.config.middleware.use OmniAuth::Builder do
  # Additional OmniAuth settings here if needed
end

# Fix for OmniAuth CSRF protection
OmniAuth.config.allowed_request_methods = [:post, :get]
