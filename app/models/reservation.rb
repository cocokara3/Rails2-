class Reservation < ApplicationRecord
  #各モデルとの関連付け
  belongs_to :user
  belongs_to :room
# バリデーションの設定
  validates :start_date, presence: true
  validates :end_date, presence: true
  validates :person_num, presence: true, numericality: { greater_than_or_equal_to: 1 }

  # カスタムバリデーション
  validate :start_date_cannot_be_in_the_past
  validate :end_date_must_be_after_start_date

  private

  # チェックイン日が本日以降か
  def start_date_cannot_be_in_the_past
    if start_date.present? && start_date < Date.today
      errors.add(:start_date, "は本日以降の日付を選択してください")
    end
  end

  # チェックアウト日がチェックイン日より後か
  def end_date_must_be_after_start_date
    if start_date.present? && end_date.present? && end_date <= start_date
      errors.add(:end_date, "はチェックイン日より後の日付を選択してください")
    end
  end
end