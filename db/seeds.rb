# Знаходимо існуючих юзерів
user1 = User.find_by(username: 'testuser')
user2 = User.find_by(username: 'testuser2')

unless user1 && user2
  puts "Users not found! Make sure testuser and seconduser exist."
  exit
end

# Масив тестових caption'ів
captions = [
  "Morning walk with my pup 🐾",
  "Look at this fluffy face!",
  "Sunday vibes with my cat 😺",
  "Best friends forever 🐶❤️",
  "My little bunny loves carrots 🥕",
  "Golden hour with my golden boy",
  "This face melts my heart every time",
  "Nap time is the best time 😴",
  "We go everywhere together 🐾",
  "Just a dog and his stick 🌿",
  "Caught mid-zoomies 💨",
  "Professional treat inspector at work",
  "My cat thinks she owns the place. She's right.",
  "Weekend adventures with my best pal",
  "Is it treat time yet? Asking for a friend.",
  "Currently being judged by my cat",
  "Morning cuddles before coffee ☕",
  "This derp face gets me every time 😂",
  "Sunbathing professionals 🌞",
  "When your pet is also your therapist",
]

puts "Creating posts for testuser..."
20.times do |i|
  post = user1.posts.create!(
    caption: captions[i % captions.length]
  )
  puts "  Created post #{i + 1}/20 for #{user1.username}"
end

puts "Creating posts for seconduser..."
20.times do |i|
  post = user2.posts.create!(
    caption: captions[(i + 5) % captions.length]
  )
  puts "  Created post #{i + 1}/20 for #{user2.username}"
end

puts "Done! Created 40 posts total."
puts "testuser: #{user1.posts.count} posts"
puts "seconduser: #{user2.posts.count} posts"
