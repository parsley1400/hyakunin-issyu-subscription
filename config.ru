require 'bundler'
Bundler.require

require './app'
run Sinatra::Application

require 'yaml'
YAML.safe_load(File.read('config/database.yml'), aliases: true)
