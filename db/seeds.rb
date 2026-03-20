# Clear old data
Weather.destroy_all
City.destroy_all

# Create cities
cities = [
  { name: "Winnipeg", country: "Canada", lat: 49.8951, lon: -97.1384 },
  { name: "Toronto", country: "Canada", lat: 43.6510, lon: -79.3470 },
  { name: "Delhi", country: "India", lat: 28.7041, lon: 77.1025 },
  { name: "London", country: "UK", lat: 51.5074, lon: -0.1278 },
  { name: "New York", country: "USA", lat: 40.7128, lon: -74.0060 }
]

cities.each do |c|
  city = City.create!(
    name: c[:name],
    country: c[:country],
    latitude: c[:lat],
    longitude: c[:lon]
  )

  # 🔥 ADD WEATHER DATA (IMPORTANT)
  3.times do
    Weather.create!(
      temperature: rand(10..30),
      humidity: rand(40..90),
      condition: ["Sunny", "Cloudy", "Rainy"].sample,
      city: city
    )
  end
end

puts "Cities + Weather created!"