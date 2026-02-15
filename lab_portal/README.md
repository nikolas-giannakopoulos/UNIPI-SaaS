# Lab Portal

Εφαρμογή για διαχείριση εργαστηριακών ασκήσεων, φτιαγμένη με Rails. Εργασία για το μάθημα **Υπηρεσιοστρεφές Λογισμικό** (SaaS) στο Πανεπιστήμιο Πειραιώς.

## Stack

- Ruby on Rails 8.1.2
- SQLite3
- Devise (authentication)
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

Ανοίγεις browser στο `http://localhost:3000`

## Google OAuth

Χρειάζεσαι `.env` αρχείο στον root φάκελο:

```
GOOGLE_CLIENT_ID=your_client_id
GOOGLE_CLIENT_SECRET=your_client_secret
```

Τα credentials τα παίρνεις από το Google Cloud Console.

## Τι κάνει η εφαρμογή

**Posts** — Δημιουργία, επεξεργασία, διαγραφή posts. Υπάρχουν κατηγορίες και αναζήτηση.

**Φιλίες** — Στέλνεις αίτημα φιλίας, ο άλλος κάνει accept/reject, βλέπεις τη λίστα φίλων σου.

**Μηνύματα** — 1-to-1 και ομαδικά μηνύματα. Real-time με Action Cable.

**Ειδοποιήσεις** — Ειδοποιήσεις για αιτήματα φιλίας και νέα μηνύματα. Live updates με Turbo Streams.

**Authentication** — Login με email/password ή μέσω Google OAuth2.

## Database Schema

| Πίνακας | Πεδία |
|---------|-------|
| users | email, encrypted_password, provider, uid, name |
| posts | title, content, user_id |
| categories | name |
| friendships | initiator_id, receiver_id, status (pending/accepted/rejected) |
| conversations | is_group, name |
| messages | conversation_id, user_id, content |
| notifications | user_id, notifiable_id, notifiable_type, notification_type, message, read_at |
