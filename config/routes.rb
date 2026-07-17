# config/routes.rb
Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :stories do
        resources :chapters, only: [ :index, :show, :create, :update, :destroy ]
      end
    end
  end
end
