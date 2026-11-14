# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
require_relative 'seeds/cards_seed.rb'

# Demo users and readings contain known credentials and sample data, so they
# are only created in development. Production seeds the canonical cards.
if Rails.env.development?
  require 'faker'
  require_relative 'seeds/users_seed.rb'
  require_relative 'seeds/readings_seed.rb'
end
