class Post < ApplicationRecord
  belongs_to :user
# この一行を追加（名前は image にしましょう）
  has_one_attached :image
# タイトルと内容は「空っぽ（blank）」だと保存できないようにする
  validates :title, presence: true
  validates :body, presence: true


end
