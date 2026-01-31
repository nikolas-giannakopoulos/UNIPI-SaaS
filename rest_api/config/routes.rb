Rails.application.routes.draw do
  # Authentication routes
  post 'signup', to: 'users#create'
  post 'auth/login', to: 'authentication#login'
  get 'auth/logout', to: 'authentication#logout'

  # Todos routes with nested items
  resources :todos do
    resources :items
  end
end
