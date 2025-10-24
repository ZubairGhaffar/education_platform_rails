Rails.application.routes.draw do
  devise_for :users, skip: [ :registrations ],
    controllers: {
      sessions: "users/sessions"
      # Remove registrations from here since we're skipping it
    }

  root "dashboard#index"
  get "dashboard", to: "dashboard#index"

  resources :courses do
    resources :assignments, only: [ :new, :create, :destroy ]
    resource :enrollment, only: [ :create, :destroy ]
  end

  resources :users, only: [ :index, :show, :new, :create, :edit, :update, :destroy ]

  resources :submissions, only: [ :index ]

  resources :assignments do
    resources :questions, only: [ :new, :create, :edit, :update, :destroy ]
    resources :submissions, only: [ :index, :new, :create, :show, :update ]
  end
end
