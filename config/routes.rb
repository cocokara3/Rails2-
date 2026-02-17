Rails.application.routes.draw do
  get "rooms/index"
  get "rooms/show"
  get "rooms/new"
  get "rooms/create"
  #ルートパス（トップページ）の設定
  root 'top_pages#index'

  #  Deviseの設定
  devise_for :users

  # ユーザー関連のルーティング
  resources :users, only: [] do
   collection do
     get :account  # （マイページ用）
     get :profile          # （プロフィール用）
     get :edit_profile # （プロフィール編集用）
     patch :profile_update  # （プロフィール更新処理用）
    end
 end

  # 施設関連のルーティング
  resources :rooms, only: [:index, :show, :new, :create] do
    collection do
      get 'search' # （検索用）
   end
 end

 # 予約関連のルーティング
 resources :reservations, only: [:index, :create] do
   collection do
     post 'confirm' # （予約確認用）
   end
 end
  # デフォルト設定 
  get "up" => "rails/health#show", as: :rails_health_check
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
end