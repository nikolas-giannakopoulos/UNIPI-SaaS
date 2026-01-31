# REST API - Todo Management

Εργασία για το μάθημα Υπηρεσιοστρεφές Λογισμικό - Θέμα 2

## Τεχνολογίες

- Ruby on Rails 8.1.2 (API mode)
- JWT για authentication
- RSpec για tests
- SQLite3

## Εγκατάσταση

```bash
bundle install
rails db:create db:migrate
```

## Εκτέλεση

```bash
rails server
```

## Testing

```bash
bundle exec rspec
```

## API Endpoints

### Authentication

**Signup:**
```bash
http POST localhost:3000/signup name="John Doe" email="john@example.com" password="password123"
```

**Login:**
```bash
http POST localhost:3000/auth/login email="john@example.com" password="password123"
```

**Logout:**
```bash
http GET localhost:3000/auth/logout "Authorization:Bearer YOUR_TOKEN"
```

### Todos

**List all todos:**
```bash
http GET localhost:3000/todos "Authorization:Bearer YOUR_TOKEN"
```

**Create todo:**
```bash
http POST localhost:3000/todos title="New Todo" "Authorization:Bearer YOUR_TOKEN"
```

**Get todo:**
```bash
http GET localhost:3000/todos/1 "Authorization:Bearer YOUR_TOKEN"
```

**Update todo:**
```bash
http PUT localhost:3000/todos/1 title="Updated" "Authorization:Bearer YOUR_TOKEN"
```

**Delete todo:**
```bash
http DELETE localhost:3000/todos/1 "Authorization:Bearer YOUR_TOKEN"
```

### Todo Items

**Create item:**
```bash
http POST localhost:3000/todos/1/items name="Item 1" done:=false "Authorization:Bearer YOUR_TOKEN"
```

**Get item:**
```bash
http GET localhost:3000/todos/1/items/1 "Authorization:Bearer YOUR_TOKEN"
```

**Update item:**
```bash
http PUT localhost:3000/todos/1/items/1 name="Updated" done:=true "Authorization:Bearer YOUR_TOKEN"
```

**Delete item:**
```bash
http DELETE localhost:3000/todos/1/items/1 "Authorization:Bearer YOUR_TOKEN"
```

## Database Schema

### users
- name
- email (unique)
- password_digest

### todos
- title
- created_by_id (foreign key → users)

### items
- name
- done (boolean, default: false)
- todo_id (foreign key → todos)

## Responses

Όλα τα responses είναι σε JSON format.

**Success:** 200, 201, 204
**Errors:** 401 (Unauthorized), 404 (Not Found), 422 (Validation Error)
