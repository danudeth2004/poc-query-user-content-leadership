class Comment < ApplicationRecord
  has_many :user_comments, dependent: :destroy
  has_many :users, through: :user_comments

  has_many :comment_contents, dependent: :destroy
  has_many :contents, through: :comment_contents
end
