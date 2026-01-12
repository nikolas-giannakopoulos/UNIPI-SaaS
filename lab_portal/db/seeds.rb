# Lab Portal Seed Data
# Δεδομένα αρχικοποίησης για το σύστημα

puts "Δημιουργία κατηγοριών..."

# Κατηγορίες μαθημάτων
categories = [
  "Λειτουργικά Συστήματα",
  "Βάσεις Δεδομένων", 
  "Ανάπτυξη Web",
  "Δίκτυα Υπολογιστών",
  "Αλγόριθμοι",
  "Τεχνητή Νοημοσύνη"
]

categories.each do |cat_name|
  Category.find_or_create_by!(name: cat_name)
end

puts "Δημιουργήθηκαν #{Category.count} κατηγορίες"

# Sample users (θα χρειαστεί να τρέξει μετά το migration)
# Uncomment αυτά μετά το rails db:migrate

=begin
puts "Δημιουργία χρηστών..."

users_data = [
  { email: "giwrgos@unipi.gr", name: "Γιώργος Παπαδόπουλος", password: "password123" },
  { email: "maria@unipi.gr", name: "Μαρία Νικολάου", password: "password123" },
  { email: "nikos@unipi.gr", name: "Νίκος Αθανασίου", password: "password123" },
  { email: "eleni@unipi.gr", name: "Ελένη Κωνσταντίνου", password: "password123" },
  { email: "dimitris@unipi.gr", name: "Δημήτρης Ιωάννου", password: "password123" }
]

users = users_data.map do |user_data|
  User.find_or_create_by!(email: user_data[:email]) do |user|
    user.name = user_data[:name]
    user.password = user_data[:password]
    user.password_confirmation = user_data[:password]
  end
end

puts "Δημιουργήθηκαν #{User.count} χρήστες"

# Sample posts
puts "Δημιουργία posts..."

posts_data = [
  {
    title: "Ζητάω βοήθεια για την εργασία στα Λειτουργικά",
    content: "Καλησπέρα,\n\nΨάχνω κάποιον για να κάνουμε μαζί την εργασία στα Λειτουργικά Συστήματα. Έχω ήδη κάποιες ιδέες για το project αλλά θα ήθελα να βρω ομάδα. Ενδιαφέρεται κανείς;",
    user: users[0],
    categories: ["Λειτουργικά Συστήματα"]
  },
  {
    title: "Πρόταση για ομαδική εργασία Web Development",
    content: "Θέλω να φτιάξω μια ομάδα 3 ατόμων για το project του μαθήματος Ανάπτυξη Web. Σκέφτομαι να κάνουμε ένα e-shop με React και Node.js. Ποιος ενδιαφέρεται;",
    user: users[1],
    categories: ["Ανάπτυξη Web"]
  },
  {
    title: "Tips για την εργασία στις Βάσεις Δεδομένων",
    content: "Για όσους κάνουν την εργασία στις ΒΔ, προτείνω να χρησιμοποιήσετε PostgreSQL αντί για MySQL. Είναι πιο powerful και έχει καλύτερo documentation.",
    user: users[2],
    categories: ["Βάσεις Δεδομένων"]
  },
  {
    title: "Βοήθεια με Dijkstra algorithm",
    content: "Καλημέρα, έχω κολλήσει στην υλοποίηση του Dijkstra για την άσκηση 3. Μπορεί κάποιος να με βοηθήσει; Έχω υλοποιήσει το graph αλλά δεν βγάζει σωστά αποτελέσματα.",
    user: users[3],
    categories: ["Αλγόριθμοι"]
  }
]

posts_data.each do |post_data|
  post = Post.create!(
    title: post_data[:title],
    content: post_data[:content],
    user: post_data[:user]
  )
  
  post_data[:categories].each do |cat_name|
    category = Category.find_by(name: cat_name)
    post.categories << category if category
  end
end

puts "Δημιουργήθηκαν #{Post.count} posts"

# Sample friendships
puts "Δημιουργία friendships..."

Friendship.create!(initiator: users[0], receiver: users[1], status: :accepted)
Friendship.create!(initiator: users[0], receiver: users[2], status: :accepted)
Friendship.create!(initiator: users[1], receiver: users[3], status: :accepted)
Friendship.create!(initiator: users[2], receiver: users[4], status: :pending)

puts "Δημιουργήθηκαν #{Friendship.count} friendships"

puts "\n✅ Seed data completed!"
puts "Χρήστες: #{User.count}"
puts "Posts: #{Post.count}"
puts "Categories: #{Category.count}"
puts "Friendships: #{Friendship.count}"
=end

puts "\n✅ Κατηγορίες δημιουργήθηκαν!"
puts "Για να δημιουργήσετε sample χρήστες και posts, αφαιρέστε τα σχόλια από το seeds.rb"
