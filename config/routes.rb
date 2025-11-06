Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # API endpoints
  get "hello" => "api#hello"
  
  namespace :api do
    namespace :v1 do
      resources :applications, param: :token, only: [:create, :show, :update] do
        resources :chats, param: :number, only: [:create, :index, :show] do
          get 'messages/search', to: 'messages#search'
          resources :messages, param: :number, only: [:create, :index, :show]
        end
      end
    end
  end

  # Defines the root path route ("/")
  # root "posts#index"
end
