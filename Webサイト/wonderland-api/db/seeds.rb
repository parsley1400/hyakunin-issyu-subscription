require "csv"

CSV.foreach('db/seed/api-db-2.csv', headers: true) do |row|
  City.create(
    name: row['name'],
    region: row['region'],
    population: row['population'],
    area: row['area'],
    spell: row['spell']
  )
end