class RoomsController < ApplicationController
  before_action :authenticate_user!

  # 施設一覧ページ（自分が作成したデータだけ）
  def index
    @rooms = current_user.rooms
  end

  def show
    @room = Room.find(params[:id])
  end

  def new
    @room = current_user.rooms.build
  end

  def create
    @room = current_user.rooms.build(room_params)
    if @room.save
      redirect_to rooms_path, notice: "施設を登録しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

# Strong Parametersの設定 画面から送られてきたデータの中から、保存して良いものだけを厳選
  def room_params
    params.require(:room).permit(:name, :introduction, :price, :address, :image)
  end
end