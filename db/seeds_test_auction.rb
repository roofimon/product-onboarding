# db/seeds_test_auction.rb
user = User.create!(
  name: "Test",
  surname: "User",
  email: "test#{Time.now.to_i}@example.com",
  password: "password",
  status: :active
)

product = Product.create!(
  name: "Test Product",
  description: "This is a test product description",
  open_price: 100,
  price_per_bid: 10,
  user: user
)

auction = Auction.create!(
  product: product,
  provider: user,
  start_date: Date.today,
  start_time: Time.now,
  end_date: Date.today + 7.days,
  end_time: Time.now + 2.hours,
  status: :created
)

puts "Auction created successfully: #{auction.persisted?}"
puts "Auction status: #{auction.status}"
puts "Auction provider: #{auction.provider.name}"
puts "Auction product: #{auction.product.name}"
puts "User auctions count: #{user.auctions.count}"
puts "Product auctions count: #{product.auctions.count}"
