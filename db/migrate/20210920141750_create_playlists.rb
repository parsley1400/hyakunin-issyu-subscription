class CreatePlaylists < ActiveRecord::Migration[6.1]
  def change
    create_table :playlists do |t|
      t.string :name
      t.text :explanation
      t.boolean :private , default: false
      t.string :key
      t.integer :view, default: 0
      t.timestamps null: false
    end
  end
end
