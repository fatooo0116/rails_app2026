Rails.application.routes.draw do
  get "temples/index"
  get "temples/show"
  get "temples/new"
  get "temples/edit"
  resources :products
  devise_for :members
  # get "home/index"
  root "home#index"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
  devise_scope :member do
    get "/members/sign_out" => "devise/sessions#destroy"
  end


  # 會員專屬頁面
  get "members/dashboard", to: "members#dashboard"



  resources :temples

  resources :staffs

  # ... 其他資源 ...
  resources :print_tpls # <-- 確保這行存在


  ## resources :believers
  resources :believers do
    resources :consumption_records # <-- 巢狀資源
  end


  resources :products, only: [ :index, :show ]
  resources :cart_items, except: [ :new, :edit ]
  resources :orders, only: [ :index, :show, :create ]

  # API routes for AJAX cart updates
  namespace :api do
    resources :cart_items, only: [ :create, :update, :destroy ]
  end
end
