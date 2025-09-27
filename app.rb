require 'bundler/setup'
Bundler.require
require 'sinatra/reloader' if development?

require 'sinatra/activerecord'
require './models'

get '/' do
    @musics = Music.all.order(view: :desc).order(id: :asc).limit(5)
    @playlists = Playlist.all.order(view: :desc).order(id: :asc).limit(6)
    erb :index
end

get '/search/music' do
    key = params[:keyword]
    @results = Music.where("first_1 LIKE ? OR first_2 LIKE ? OR first_3 LIKE ? OR second_1 LIKE ? OR second_2 LIKE ?", "%#{key}%", "%#{key}%", "%#{key}%", "%#{key}%", "%#{key}%" )
    # @results = Music.where("first_1 LIKE ?", "%#{key}%")

    # tag = Tag.find_by(name: key)
    # tagmusics = MusicTag.where(tag_id: tag.id)
    # @tagmusics = Music.find(tagmusic.music_id)

    # @playlists = Playlist.where("name LIKE ?", "%#{key}%")

    # @results = musics.merge(tagmusics)
    erb :search
end

get '/search/playlist' do
    key = params[:keyword]
    @results = Playlist.where("name LIKE ? OR explanation LIKE ?", "%#{key}%", "%#{key}%" )
    erb :search_playlist
end

get '/ranking' do
    @musics = Music.all.order(view: :desc).order(id: :asc).limit(100)
    erb :ranking
end

get '/music/:id' do
    @music = Music.find(params[:id])
    @music.view = @music.view + 1
    @music.save

    @tagids = MusicTag.where(music_id: params[:id])

    @musics = Music.all.order(view: :desc).order(id: :asc).limit(100)
    erb :music
end

get '/playlist' do
    @playlists = Playlist.all.order(view: :desc).order(id: :asc)
    erb :playlist_all
end

get '/playlist/:id' do
    @playlist = Playlist.find(params[:id])
    @playlist.view = @playlist.view + 1
    @playlist.save

    @musicids = MusicPlaylist.where(playlist_id: @playlist.id)
    @id = params[:id]
    erb :playlist
end

get '/playlist/:list_id/music/:id' do
    @music = Music.find(params[:id])
    @music.view = @music.view + 1
    @music.save

    @tagids = MusicTag.where(music_id: params[:id])

    @id = params[:list_id]
    @lists = MusicPlaylist.where(playlist_id: params[:list_id])
    erb :playlist_music
end

set :bind, '0.0.0.0'
set :port, ENV['PORT'] || 4567