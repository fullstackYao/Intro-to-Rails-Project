Rails.application.routes.draw do
  root "home#index"
  get "/about", to: "home#about"

  resources :neighborhoods, only: [:index, :show]
  resources :cafes, only: [:index, :show]
  resources :tags, only: [:show]
end
