class CreateMusics < ActiveRecord::Migration[6.1]
  def change
    create_table :musics do |t|
      t.string :first_1
      t.string :first_2
      t.string :first_3
      t.string :second_1
      t.string :second_2
      t.string :writer
      t.text :translation
      t.string :similar
      t.string :color
      t.integer :view, default: 0
      t.timestamps null: false
    end
  end
end
