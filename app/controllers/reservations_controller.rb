class ReservationsController < ApplicationController
  before_action :authenticate_user!

  def index
    @reservations = current_user.reservations.includes(:room)
  end

  def confirm
    @reservation = Reservation.new(reservation_params)
    @reservation.user_id = current_user.id
    @room = Room.find(params[:reservation][:room_id])
    
    # 宿泊日数の計算
    if @reservation.start_date && @reservation.end_date
      @stay_days = (@reservation.end_date - @reservation.start_date).to_i
      # 合計金額の計算
      @total_price = @stay_days * @reservation.person_num * @room.price
    end

    # バリデーションチェック
    if @reservation.invalid?
      render "rooms/show", status: :unprocessable_entity
    end
  end

  # 予約確定アクション
 def create
   @reservation = Reservation.new(reservation_params)
   # current_user.id が params に含まれていない場合に備えてセット
   @reservation.user_id = current_user.id
  
   if @reservation.save
     # 成功したら予約一覧ページへ
     redirect_to reservations_path, notice: "予約が完了しました"
   else
     # 失敗したら詳細ページに戻す
     redirect_to room_path(@reservation.room_id), alert: "予約に失敗しました"
   end
 end

  private

  def reservation_params
    params.require(:reservation).permit(:start_date, :end_date, :person_num, :room_id, :user_id)
  end
end