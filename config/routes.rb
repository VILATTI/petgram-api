Rails.application.routes.draw do
  devise_for :users,
    path: '',
    path_names: {
      sign_in: 'users/login',
      sign_out: 'users/logout',
      registration: 'users/signup'
    },
    controllers: {
      sessions: 'users/sessions',
      registrations: 'users/registrations'
    }

  namespace :api do
    namespace :v1 do
      resources :posts, only: [:index, :create, :destroy] do
        resource :like, only: [:create, :destroy], module: :posts
        resources :comments, only: [:index, :create, :destroy]
      end
      get '/explore', to: 'posts#explore'
      get '/me', to: 'users#me'
      resources :users, only: [:show] do
        resource :follow, only: [:create, :destroy], module: :users
      end
      get '/search/users', to: 'users#search'
      resources :notifications, only: [:index] do
        collection do
          patch :mark_all_read
        end
      end
    end
  end
end
