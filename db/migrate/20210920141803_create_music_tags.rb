class CreateMusicTags < ActiveRecord::Migration[6.1]
  def change
    create_table :music_tags do |t|
      t.integer :music_id
      t.integer :tag_id
      t.timestamps null: false
    end
  end
end
