# Lab Portal - Οδηγίες Εκτέλεσης

## Γρήγορη Εκκίνηση

### 1. Εγκατάσταση Dependencies

```bash
cd /home/nikolas/projects/lab_portal

# Εγκατάσταση Ruby gems
bundle install
```

### 2. Δημιουργία Database

```bash
# Δημιουργία βάσης δεδομένων
rails db:create

# Εκτέλεση migrations
rails db:migrate

# Φόρτωση αρχικών δεδομένων (κατηγορίες)
rails db:seed
```

### 3. Εκκίνηση Εφαρμογής

```bash
rails server
```

Ανοίξτε τον browser στο: **http://localhost:3000**

## Δημιουργία Test Χρηστών

Μετά την εκτέλεση του `rails db:migrate`, μπορείτε να δημιουργήσετε sample users:

1. Ανοίξτε το αρχείο `db/seeds.rb`
2. Διαγράψτε τα `=begin` και `=end` (γραμμές 25 και 108)
3. Τρέξτε: `rails db:seed`

Αυτό θα δημιουργήσει:
- 5 test χρήστες με emails: `giwrgos@unipi.gr`, `maria@unipi.gr`, κλπ
- Password για όλους: `password123`
- 4 sample posts
- Μερικές friendships

## Εναλλακτικά: Δημιουργία Χρήστη Μόνοι Σας

1. Πηγαίνετε στο http://localhost:3000
2. Κάντε κλικ στο "Sign up"
3. Συμπληρώστε:
   - Name (υποχρεωτικό)
   - Email
   - Password (min 6 χαρακτήρες)

## OAuth Setup (Προαιρετικό)

Για να δουλέψει το Google login:

1. Δημιουργήστε αρχείο `.env` στο root του project:

```bash
# Google OAuth
GOOGLE_CLIENT_ID=your_client_id_here
GOOGLE_CLIENT_SECRET=your_client_secret_here
```

2. Προσθέστε το gem `dotenv-rails` στο Gemfile:

```ruby
gem 'dotenv-rails', groups: [:development, :test]
```

3. Τρέξτε: `bundle install`

## Devise Views (Προαιρετικό)

Για να κα customize τα login/signup forms:

```bash
rails generate devise:views
```

Τα views θα δημιουργηθούν στο `app/views/devise/`

## Χρήσιμες Εντολές

```bash
# Reset database
rails db:reset

# Rollback τελευταίο migration  
rails db:rollback

# Rails console
rails console

# Διαγραφή όλων των records
rails runner "User.destroy_all; Post.destroy_all; Category.destroy_all"

# Check routes
rails routes
```

## Δομή Project

```
app/
├── models/          # User, Post, Category, Friendship, Message, κλπ
├── controllers/     # Όλοι οι controllers
├── views/           # Όλα τα view templates
└── assets/
    └── stylesheets/ # CSS styling

config/
├── routes.rb        # Όλα τα routes
└── initializers/
    └── devise.rb    # Devise + OAuth config

db/
├── migrate/         # Database migrations
└── seeds.rb         # Αρχικά δεδομένα
```

## Troubleshooting

### "bundle: command not found"

```bash
gem install bundler
```

### "rails: command not found"

```bash
bundle install
# Ή
gem install rails
```

### Πρόβλημα με SQLite3

```bash
sudo apt-get install libsqlite3-dev
bundle install
```

### Port 3000 σε χρήση

```bash
# Χρήση διαφορετικού port
rails server -p 3001
```

## Χαρακτηριστικά

- ✅ Login/Register (local + Google)
- ✅ Posts με κατηγορίες
- ✅ Search & filter posts
- ✅ Προσθήκη επαφών (friendships)
- ✅ Direct messaging (1-to-1 και groups)
- ✅ Real-time notifications
- ✅ User profiles

---

**Καλή επιτυχία!** 🎓
