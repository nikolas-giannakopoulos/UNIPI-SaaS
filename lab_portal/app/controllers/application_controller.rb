class ApplicationController < ActionController::Base
  # Mono modern browsers gia logous styling
  allow_browser versions: :modern

  # Mporei na xrisimopoihsei cached version tou importmap
  stale_when_importmap_changes

  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name])
    devise_parameter_sanitizer.permit(:account_update, keys: [:name, :bio, :avatar_url])
  end
end
