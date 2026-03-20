Rails.application.routes.draw do
  root "cities#index"

  resources :cities, only: [:index, :show]

  get "about", to: "pages#about"
end