require "csv"

CSV.foreach('db/csv/music.csv', headers: true) do |row|
  Music.create(
    first_1: row['first_1'],
    first_2: row['first_2'],
    first_3: row['first_3'],
    second_1: row['second_1'],
    second_2: row['second_2'],
    writer: row['writer'],
    translation: row['translation'],
    color: row['color']
  )
end

CSV.foreach('db/csv/tag.csv', headers: true) do |row|
  Tag.create(
    name: row['name']
  )
end

CSV.foreach('db/csv/music_tag.csv', headers: true) do |row|
  MusicTag.create(
    music_id: row['music_id'],
    tag_id: row['tag_id']
  )
end

CSV.foreach('db/csv/playlist.csv', headers: true) do |row|
  Playlist.create(
    name: row['name'],
    explanation: row['explanation'],
    private: row['private'],
    key: row['key']
  )
end

CSV.foreach('db/csv/music_playlist.csv', headers: true) do |row|
  MusicPlaylist.create(
    music_id: row['music_id'],
    playlist_id: row['playlist_id']
  )
end