class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

 # 追記：名前を必須項目にするバリデーション
  validates :name, presence: true      
 # 追記：ユーザーは一つのアバター画像を持てるようにする
  has_one_attached :avatar
end
