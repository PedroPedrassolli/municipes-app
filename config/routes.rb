Rails.application.routes.draw do
  devise_for :users, controllers: { sessions: "users/sessions" }

  root "municipes#index"
  resources :municipes, except: %i[ index destroy ]
  resources :ceps, only: :show

  get "up" => "rails/health#show", as: :rails_health_check
end
