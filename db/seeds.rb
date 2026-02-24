# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

puts 'Creating 5 fake restaurants...'

5.times do
  restaurant = Restaurant.new(
    name: Faker::Restaurant.unique.name,
    address: Faker::Address.unique.full_address,
    phone_number: Faker::PhoneNumber.unique.phone_number_with_country_code,
    category: ["chinese", "italian", "japanese", "french", "belgian"].sample
  )
  restaurant.save!
end
puts 'Restaurants Finished!'

puts 'Creating 15 fake reviews...'

puts 'Creating reviews for each restaurant...'

Restaurant.find_each do |restaurant|
  rand(0..3).times do
    restaurant.reviews.create!(
      rating: rand(0..5),
      content: Faker::Restaurant.review
    )
  end
end
puts 'Reviews Finished!'