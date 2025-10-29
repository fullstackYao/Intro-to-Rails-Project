require "csv"
require "faker"

# Tags
tag_names = %w[Specialty Espresso Bakery Patio Wifi Vegan Dessert]
tags = tag_names.map { |n| Tag.find_or_create_by!(name: n) }

# Neighborhoods via Faker
neighborhoods = 10.times.map do
  Neighborhood.create!(
    name: Faker::Address.community,
    city: "Winnipeg"
  )
end

csv_path = Rails.root.join("data", "cafes.csv")
if File.exist?(csv_path)
  CSV.foreach(csv_path, headers: true) do |row|
    cafe = Cafe.create!(
      name: row["name"],
      address: row["address"],
      postal: row["postal"],
      website: row["website"],
      neighborhood: neighborhoods.sample
    )
    cafe.tags << tags.sample(rand(1..3))
  end
end

100.times do
  cafe = Cafe.create!(
    name: "#{Faker::Coffee.blend_name} Cafe",
    address: Faker::Address.street_address,
    postal: "#{%w[A B C E G H J K L M N P R S T V X Y].sample}#{rand(10)}#{%w[A B C E G H J K L M N P R S T V W X Y Z].sample} #{rand(10)}#{%w[A B C E G H J K L M N P R S T V W X Y Z].sample}#{rand(10)}",
    website: "https://example.com/#{Faker::Internet.slug}",
    neighborhood: neighborhoods.sample
  )
  cafe.tags << tags.sample(rand(1..4))
end

Cafe.find_each do |cafe|
  rand(1..5).times do
    Review.create!(
      cafe: cafe,
      author: Faker::Name.first_name,
      rating: rand(1..5),
      body: Faker::Coffee.notes
    )
  end
end

puts "Seeded: #{Neighborhood.count} neighborhoods, #{Cafe.count} cafes, #{Review.count} reviews, #{Tag.count} tags"
