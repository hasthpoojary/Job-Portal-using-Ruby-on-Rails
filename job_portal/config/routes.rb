Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  devise_for :users, controllers: {
    sessions: "users/sessions",
    registrations: "users/registrations"
  }

  resources :jobs do
    resources :applications, only: %i[new create index update]
  end

  namespace :admin do
    resources :users
    resources :jobs
    resources :applications
    root to: "dashboard#index"
  end

  namespace :employer do
    resources :jobs
    resources :applications, only: %i[index update]
    root to: "dashboard#index"
  end

  namespace :candidate do
    resources :applications, only: %i[index]
    root to: "dashboard#index"
  end

  root to: "jobs#index"
end
