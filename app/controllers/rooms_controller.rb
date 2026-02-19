class RoomsController < ApplicationController
  before_action :authenticate_user!

  # 施設一覧ページ（自分が作成したデータだけ）
  def index
    @rooms = current_user.rooms
  end

  def show
    @room = Room.find(params[:id])
    @reservation = Reservation.new # 予約フォーム用のインスタンス変数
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
 def search
   # 全ての施設を対象にする
   @rooms = Room.all

   # エリア検索（住所に対してあいまい検索）
   if params[:area].present?
     @rooms = @rooms.where("address LIKE ?", "%#{params[:area]}%")
   end

   # フリーワード検索（施設名 or 施設詳細に対してあいまい検索）
   if params[:keyword].present?
     @rooms = @rooms.where("name LIKE ? OR introduction LIKE ?", "%#{params[:keyword]}%", "%#{params[:keyword]}%")
   end

   # 合計件数を取得
   @count = @rooms.count
 end
  private

# Strong Parametersの設定 画面から送られてきたデータの中から、保存して良いものだけを厳選
  def room_params
    params.require(:room).permit(:name, :introduction, :price, :address, :image)
  end
end