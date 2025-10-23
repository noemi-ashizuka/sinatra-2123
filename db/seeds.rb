require 'faker'

Restaurant.destroy_all

puts "Creating restaurants!"

10.times do
  Restaurant.create!(
    name: Faker::Restaurant.name,
    address: Faker::Address.city
  )
end

puts "Done"
