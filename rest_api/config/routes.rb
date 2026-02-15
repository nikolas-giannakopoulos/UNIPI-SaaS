Rails.application.routes.draw do
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'

  post 'signup', to: 'users#create'
  post 'auth/login', to: 'authentication#login'
  get 'auth/logout', to: 'authentication#logout'

  resources :todos do
    resources :items
  end
end
