class CreateUserLikeContents < ActiveRecord::Migration[8.1]
  def change
    create_table :user_like_contents do |t|
      t.references :user, null: false, foreign_key: true
      t.references :content, null: false, foreign_key: true

      t.timestamps
    end
  end
end
