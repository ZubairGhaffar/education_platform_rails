Rails.application.routes.draw do
  devise_for :users, skip: [ :registrations ],
    controllers: {
      sessions: "users/sessions"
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

  # Add setup routes
  get "setup/:token", to: "setup#show", as: :setup_user
  patch "setup/:token", to: "setup#update"




  # Profile routes
  get "profile", to: "profiles#show", as: :profile
  get "profile/edit", to: "profiles#edit", as: :edit_profile
  patch "profile", to: "profiles#update"
  put "profile", to: "profiles#update"

    # Profile routes
  resource :profile, only: [:show, :edit, :update, :destroy]
end
