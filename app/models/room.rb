class Room < ApplicationRecord
  belongs_to :user
  has_many :reservations, dependent: :destroy # 予約機能用
  has_one_attached :image # 施設画像用

  # バリデーションの設定
  validates :name, presence: true #必須項目
  validates :introduction, presence: true #必須項目
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 1 } #料金が1円以上
  validates :address, presence: true #必須項目
end