Rails.application.routes.draw do
  resources :personal_details

  root "sessions#new"

  get "/signup", to: "users#new"
  post "/signup", to: "users#create"
  get "/login", to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"
  get "/dashboard", to: "users#dashboard"
  get "/pincode/:pincode", to: "pincodes#show"


  resources :todos ,only: [:index,:create,:destroy] do
    member do
      patch :toggle
    end
  end

end
