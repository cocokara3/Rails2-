class UsersController < ApplicationController
  # ログインしていない状態で見せない
  before_action :authenticate_user!
# マイページ用
  def account
   @user = current_user
  end

# プロフィール表示用
  def profile
    @user = current_user
  end

  # プロフィール編集画面用
  def edit_profile
    @user = current_user
  end

  # 更新処理
  def profile_update
    @user = current_user
    if @user.update(profile_params)
      # 更新後は表示用ページ（profile）へ戻る
      redirect_to profile_users_path, notice: "プロフィールを更新しました"
    else
      render :edit_profile, status: :unprocessable_entity
    end
  end

  private
# Strong Parametersの設定 画面から送られてきたデータの中から、保存して良いものだけを厳選
  def profile_params
    params.require(:user).permit(:name, :introduction, :avatar)
  end

end