class Tweet < ApplicationRecord
  validates :text, presence: true
  belongs_to :user

  has_many :likes
  
  # ユーザーが該当ツイートをいいね済かどうかを判定するメソッド
  def liked_by?(user)
    likes.where(user_id: user.id).exists?
  end
end