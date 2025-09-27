class CreateCities < ActiveRecord::Migration[6.1]
  def change
    create_table :cities do |t|
      t.string :name
      t.string :region
      t.integer :population
      t.integer :area
      t.text :spell
    end
  end
end
