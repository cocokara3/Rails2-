Rails.application.routes.draw do
  # 1. ルートパス（トップページ）の設定
  root 'top_pages#index'

  # 2. Deviseの設定
  devise_for :users

  # 3. ユーザー一覧・詳細のルーティング
  resources :users, only: [:index, :show]

  # デフォルト設定 
  get "up" => "rails/health#show", as: :rails_health_check
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
end