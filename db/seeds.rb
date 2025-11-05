# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Cleaning database..."
Flat.destroy_all

puts "Creating flats..."
Flat.create!(
  name: 'Light & Spacious Garden Flat London',
  address: '10 Clifton Gardens London W9 1DT',
  description: 'A lovely summer feel for this spacious garden flat. Two double bedrooms, open plan living area, large kitchen and a beautiful conservatory',
  price_per_night: 75,
  number_of_guests: 3
)

Flat.create!(
  name: 'Cozy Studio in Paris',
  address: '5 rue du Faubourg Saint-Antoine, Paris',
  description: 'Small but charming studio close to Bastille. Perfect for solo travelers.',
  price_per_night: 90,
  number_of_guests: 2
)

Flat.create!(
  name: 'Luxury Villa in Marbella',
  address: '23 Calle del Sol, Marbella, Spain',
  description: 'A villa with private pool, stunning sea view and tropical garden.',
  price_per_night: 450,
  number_of_guests: 8
)

Flat.create!(
  name: 'Downtown Loft in New York',
  address: '120 Broadway, Manhattan, NY',
  description: 'Industrial-style loft with panoramic view and rooftop access.',
  price_per_night: 250,
  number_of_guests: 4
)

puts "Flats created!"
