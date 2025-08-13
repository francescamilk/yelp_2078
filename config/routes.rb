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

    # /restaurants/:restaurant_id/reviews/new (new_restaurant_review_path)
    resources :reviews, only: [ :new, :create ]
  end

  # DELETE /reviews/:id
  resources :reviews, only: :destroy
end
