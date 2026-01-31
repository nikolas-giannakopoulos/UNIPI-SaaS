# frozen_string_literal: true

# Omniauth configuration
Rails.application.config.middleware.use OmniAuth::Builder do
  # Additional OmniAuth settings here if needed
end

# OmniAuth CSRF protection - only allow POST requests for security
# Το GET είναι deprecated για security λόγους
OmniAuth.config.allowed_request_methods = [:post]

# Για development mode, επιτρέπουμε test mode
OmniAuth.config.test_mode = false unless Rails.env.production?

# Logging για debugging
OmniAuth.config.logger = Rails.logger

# Σε περίπτωση αποτυχίας, redirect στο failure callback
OmniAuth.config.on_failure = Proc.new { |env|
  OmniAuth::FailureEndpoint.new(env).redirect_to_failure
}
