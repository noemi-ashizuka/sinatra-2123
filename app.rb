require_relative "config/application"
require "sinatra"
require "sinatra/reloader"
require "sinatra/activerecord"
require "pry-byebug"

# http verb
get "/" do
  # "Hello Batch 2058!"
  @restaurants = Restaurant.all
  erb :index
end

# https://www.airbnb.com/rooms/1244685548008018524

get "/restaurants/:id" do
  id = params[:id]
  @restaurant = Restaurant.find(id) # instance
  erb :show
end

post "/restaurants" do
  name = params[:name]
  address = params[:address]
  restaurant = Restaurant.new(name: name, address: address)
  restaurant.save
  redirect "/"
end

# HTTP VERBS

# GET (get the data)
# POST (to create/send data to the server)
# PUT/PATCH (update data)
# DELETE (to delete)
