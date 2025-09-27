require 'bundler/setup'
Bundler.require
require 'sinatra/reloader' if development?

require './models'

get '/' do
    erb :index
end

get '/cities' do
  City.all.to_json # 全てのPostを返す
end

get '/city/id/:id' do
  City.find(params[:id]).to_json # :idのPostを返す
end

get '/city/name/:name' do
  City.find_by(name: params[:name]).to_json # :idのPostを返す
end

get '/cities/region/:region' do
  City.where(region: params[:region]).to_json # :idのPostを返す
end