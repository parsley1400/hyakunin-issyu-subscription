require 'bundler/setup'
Bundler.require

ActiveRecord::Base.establish_connection

class Music < ActiveRecord::Base
    has_many :music_tags
    has_many :tags, through: :music_tags
    has_many :music_playlists
    has_many :playlists, through: :music_playlists
end

class Tag < ActiveRecord::Base
    has_many :music_tags
    has_many :musics, through: :music_tags
end

class MusicTag < ActiveRecord::Base
    belongs_to :music
    belongs_to :tag
end

class Playlist < ActiveRecord::Base
    has_many :music_playlists
    has_many :musics, through: :music_playlists
end

class MusicPlaylist < ActiveRecord::Base
    belongs_to :music
    belongs_to :playlist
end