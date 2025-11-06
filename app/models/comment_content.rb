class CommentContent < ApplicationRecord
  belongs_to :comment
  belongs_to :content
end
