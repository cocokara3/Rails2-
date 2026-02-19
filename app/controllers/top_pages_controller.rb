class TopPagesController < ApplicationController
 def index
     # 新着施設を3件取得
    @recent_rooms = Room.order(created_at: :desc).limit(3)
    # エリアの選択肢
    @areas = ["東京", "大阪", "京都", "札幌"]
  end
end
