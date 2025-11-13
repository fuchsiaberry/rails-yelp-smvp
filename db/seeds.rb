# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

puts "Cleaning database ..."
Restaurant.destroy_all
restaurant_types = [ "chinese", "italian", "japanese", "french", "belgian" ]


puts "Creating Restaurants ..."
10.times do
 Restaurant.create!(name: Faker::Restaurant.name, address: Faker::Address.full_address, phone_number: Faker::Address.zip_code, category: restaurant_types.sample)
end

puts "Finished! #{Restaurant.count} restaurants were created"
