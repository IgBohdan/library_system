Rails.application.routes.draw do
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)
  devise_for :users
  # root "static_pages#landing_page"
    root "pages#home"

  get "dashboard", to: "static_pages#dashboard"

  resources :authors do
    resources :books     # ← вкладений CRUD
  end

  resources :books  # окремо тільки для списку і перегляду, тепер повний CRUD

  resources :users
  resources :loans

  namespace :api do
    namespace :v1 do
      resources :users, only: [:index, :show, :create, :update, :destroy]
      resources :posts, only: [:index, :show, :create, :update, :destroy]
    end
  end

  # Для старих постів/статей
  get "index", to: "posts#index"

  # Статичні сторінки
  get "about", to: "pages#about"
  get "survey", to: "survey#new"
  post "survey", to: "survey#submit"

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  if Rails.env.development? || Rails.env.test?
    mount Rswag::Api::Engine => '/api-docs'
    mount Rswag::Ui::Engine => '/api-docs'
  end
end
