require_relative "config/application"
require "sinatra"
require "sinatra/reloader"
require "sinatra/activerecord"
require "pry-byebug"


# router + controller

# http verb path
get "/" do
  # display all the restaurants
  # get all the restaurants from the database
  @restaurants = Restaurant.all # array of instances
  # give the restaurants to the view to display
  erb :index
  # "Hello batch 2123"
end

# https://www.airbnb.com/rooms/1209277236730323982

get "/restaurants/:id" do
  restaurant_id = params[:id]
  @restaurant = Restaurant.find(restaurant_id) # instance
  erb :show
end

post "/restaurants" do
  # binding.pry
  # {"name"=>"McDonald", "city"=>"shibuya"}
  name = params[:name]
  city = params[:city]
  # make a new restaurant instance
  restaurant = Restaurant.new(name: name, city: city)
  restaurant.save
  redirect "/"
end


# HTTP VERBS

# GET (to get data from the server)
# POST (to create/add data onto the server)
# PUT/PATCH (to update)
# DELETE (to delete)
