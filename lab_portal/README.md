# Lab Portal - Διαχείριση Portal Εργαστηριακών Ασκήσεων

Εργασία για το μάθημα Υπηρεσιοστρεφές Λογισμικό

## Τεχνολογίες

- Ruby on Rails 8.1.2
- SQLite3
- Devise for authentication
- Google OAuth2

## Εγκατάσταση

```bash
bundle install
rails db:create
rails db:migrate
```

## Εκτέλεση

```bash
rails server
```

Επίσκεψη: `http://localhost:3000`

## Google OAuth Setup

Δημιουργήστε ένα `.env` αρχείο:

```
GOOGLE_CLIENT_ID=your_client_id
GOOGLE_CLIENT_SECRET=your_client_secret
```

## Λειτουργίες

### 1. Posts Management
- Δημιουργία, επεξεργασία, διαγραφή posts
- Κατηγοριοποίηση posts
- Αναζήτηση posts

### 2. Φιλίες/Επαφές
- Αποστολή αιτημάτων φιλίας
- Αποδοχή/απόρριψη αιτημάτων
- Προβολή λίστας φίλων

### 3. Μηνύματα
- Προσωπικά μηνύματα (1-to-1)
- Ομαδικά μηνύματα
- Action Cable για real-time

### 4. Notifications
- Ειδοποιήσεις για φιλίες
- Ειδοποιήσεις για νέα μηνύματα
- Real-time updates με Turbo Streams

### 5. Authentication
- Email/Password authentication
- Google OAuth2 login

## Database Schema

### Users
- email
- encrypted_password
- provider, uid (OAuth)
- name

### Posts
- title
- content
- user_id

### Categories
- name

### Friendships
- initiator_id
- receiver_id
- status (pending, accepted, rejected)

### Conversations
- is_group
- name

### Messages
- conversation_id
- user_id
- content

### Notifications
- user_id
- notifiable_id, notifiable_type
- notification_type
- message
- read_at
