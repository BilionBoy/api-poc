# config/routes.rb
Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      post "users/login", to: "users#login"  # Certifique-se de que a rota está aqui
      resources :users, only: [ :index, :show, :create, :update, :destroy ]
    end
  end
end
