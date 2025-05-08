Rails.application.routes.draw do
  devise_for :super_admins, path: "admin", skip: [:registrations, :passwords]
  devise_for :users, path: "users", skip: [:registrations, :passwords]


  namespace :super_admin do
    get "/", to: "dashboard#index", as: :dashboard
    resources :organizations do
      resources :users
    end
  end

  authenticated :super_admin do
    root to: "super_admin/dashboard#index", as: :authenticated_root
  end

  authenticated :user do
    root to: "users#show", as: :authenticated_user_root
  end

  get "/integrations",          to: "integrations#show",    as: :integrations
  get "/integrations/connect",  to: "integrations#connect", as: :connect_integrations
  get "/integrations/callback", to: "integrations#callback", as: :callback_integrations

  resources :tv_groups, only: [:index] do
    collection do
      post :sync
    end
  end

  resources :devices do
    member do
      post :sync
    end
  end

  root to: "pages#home"

  get "up" => "rails/health#show", as: :rails_health_check
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
end
