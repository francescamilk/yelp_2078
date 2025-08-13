Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  resources :restaurants do
    collection do
      # generate custom non-paramentric routes nested inside /restaurants/...
      get :top
    end

    member do
      # generate custom paramentric routes nested inside /restaurants/:id...
      get :chef
    end
  end
end
