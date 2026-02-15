# Todo List REST API

REST API για todo lists, φτιαγμένο σε Rails. Θέμα 2 του μαθήματος SaaS.

Χρησιμοποιεί JWT authentication — πρέπει πρώτα να κάνεις signup/login και μετά να στέλνεις το token στα requests.

## Εγκατάσταση & Εκτέλεση

```bash
bundle install
rails db:create db:migrate
rails server
```

Τρέχει στο `http://localhost:3000`

## Tests

```bash
bundle exec rspec
```

## API Endpoints

### Authentication

| Method | Path | Περιγραφή |
|--------|------|-----------|
| POST | `/signup` | Εγγραφή νέου χρήστη |
| POST | `/auth/login` | Login (επιστρέφει token) |
| GET | `/auth/logout` | Logout |

### Todos

| Method | Path | Περιγραφή |
|--------|------|-----------|
| GET | `/todos` | Παίρνεις όλα τα todos σου |
| POST | `/todos` | Φτιάχνεις νέο todo |
| GET | `/todos/:id` | Βλέπεις ένα todo |
| PUT | `/todos/:id` | Αλλάζεις ένα todo |
| DELETE | `/todos/:id` | Σβήνεις ένα todo |

### Items (ανήκουν σε todo)

| Method | Path | Περιγραφή |
|--------|------|-----------|
| GET | `/todos/:id/items/:iid` | Παίρνεις ένα item |
| POST | `/todos/:id/items` | Προσθέτεις item σε todo |
| PUT | `/todos/:id/items/:iid` | Update item |
| DELETE | `/todos/:id/items/:iid` | Διαγραφή item |

## Παραδείγματα (httpie)

Εγγραφή:
```bash
http POST localhost:3000/signup name="Nikos" email="nikolas@gmail.com" password="123456"
```

Login (κρατάς το token που σου επιστρέφει):
```bash
http POST localhost:3000/auth/login email="nikolas@gmail.com" password="123456"
```

CRUD σε todos:
```bash
http GET localhost:3000/todos "Authorization: <token>"
http POST localhost:3000/todos title="Διάβασμα" "Authorization: <token>"
http PUT localhost:3000/todos/1 title="Αλλαγμένο" "Authorization: <token>"
http DELETE localhost:3000/todos/1 "Authorization: <token>"
```

CRUD σε items:
```bash
http POST localhost:3000/todos/1/items name="Κεφάλαιο 1" "Authorization: <token>"
http GET localhost:3000/todos/1/items/1 "Authorization: <token>"
http PUT localhost:3000/todos/1/items/1 done:=true "Authorization: <token>"
http DELETE localhost:3000/todos/1/items/1 "Authorization: <token>"
```

## Database

Τρεις βασικοί πίνακες:

- **users** — name, email, password_digest, auth_token
- **todos** — title, created_by_id (foreign key σε users)
- **items** — name, done, todo_id (foreign key σε todos)
