class Content < ApplicationRecord
  belongs_to :user

  has_many :user_like_contents, dependent: :destroy
  has_one :users, through: :user_like_contents

  has_many :comment_contents, dependent: :destroy
  has_many :comments, through: :comment_contents

  # Content.group(:user_id).order('COUNT(id) DESC').pluck(:user_id)
  # User.joins(:contents).group('users.id').order('COUNT(contents.id) DESC').limit(10)
end
