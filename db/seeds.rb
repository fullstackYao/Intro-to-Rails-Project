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