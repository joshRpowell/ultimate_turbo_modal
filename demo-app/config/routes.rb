Rails.application.routes.draw do
  resources :modal
  resources :posts
  resource :hide_from_backend, only: [:new, :create]

  # Pure CSS demo - no Tailwind
  get "/vanilla", to: "vanilla#index", as: :vanilla_demo
  get "/vanilla/modal", to: "vanilla#modal", as: :vanilla_modal
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  get "/custom-advance-history-url", to: redirect("/")

  # Defines the root path route ("/")
  root to: "welcome#index"
end
