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
