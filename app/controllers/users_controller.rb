class UsersController < ApplicationController
  # ログインしていない状態で一覧や詳細を見せない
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

  def profile
    @user = current_user
  end

  def profile_update
    @user = current_user
    if @user.update(profile_params)
      redirect_to profile_users_path, notice: "プロフィールを更新しました"
    else
      render :profile, status: :unprocessable_entity
    end
  end

  private

  def profile_params
    params.require(:user).permit(:name, :introduction, :avatar)
  end

end