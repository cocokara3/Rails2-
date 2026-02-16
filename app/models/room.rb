class Room < ApplicationRecord

  #userモデルとの関連付け
  belongs_to :user

  #reservationモデルとの関連付け
  has_many :reservations, dependent: :destroy # 予約機能用

 # 施設は一つの画像を持てるようにする
  has_one_attached :image 

  # バリデーションの設定
  validates :name, presence: true #必須項目
  validates :introduction, presence: true #必須項目
  validates :price, presence: true, numericality: {only_integer: true, greater_than_or_equal_to: 1 } #料金が1円以上
  validates :address, presence: true #必須項目
end