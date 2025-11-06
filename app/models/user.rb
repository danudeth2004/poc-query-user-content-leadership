class User < ApplicationRecord
  has_many :contents, dependent: :destroy

  has_many :user_comments, dependent: :destroy
  has_many :comments, through: :user_comments

  has_many :user_like_contents, dependent: :destroy
  has_many :contents, through: :user_like_contents
end
