class CreateCommentContents < ActiveRecord::Migration[8.1]
  def change
    create_table :comment_contents do |t|
      t.references :comment, null: false, foreign_key: true
      t.references :content, null: false, foreign_key: true

      t.timestamps
    end
  end
end
