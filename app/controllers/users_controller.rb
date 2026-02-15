class UsersController < ApplicationController
  # ログインしていない状態で一覧や詳細を見せない場合はこれ（仕様に合わせて）
  before_action :authenticate_user!

  def index
    @users = User.all
  end

  def show
    @user = User.find(params[:id])
  end
  
  def account
  @user = current_user
end
end