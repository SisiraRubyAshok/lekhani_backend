class CreateChapters < ActiveRecord::Migration[8.1]
  def change
    create_table :chapters do |t|
      t.string :title
      t.text :content
      t.integer :position
      t.references :story, null: false, foreign_key: true
      t.datetime :published_at

      t.timestamps
    end
  end
end
