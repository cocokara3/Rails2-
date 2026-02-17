class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

 # 名前を必須項目にするバリデーション
  validates :name, presence: true      
 # ユーザーは一つのアバター画像を持てるようにする
  has_one_attached :avatar
  #各モデルとの関連付け
  has_many :rooms, dependent: :destroy
  has_many :reservations, dependent: :destroy
end
