# REST API Documentation

Θέμα 2 - Todo Management API

## Base URL
`http://localhost:3000`

## Authentication
Χρήση JWT tokens στο Authorization header:
```
Authorization: Bearer YOUR_TOKEN_HERE
```

---

## Endpoints

### 1. POST /signup
Δημιουργία νέου χρήστη

**Request:**
```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password123"
}
```

**HTTPie:**
```bash
http POST localhost:3000/signup name="John Doe" email="john@example.com" password="password123"
```

---

### 2. POST /auth/login
Login χρήστη

**Request:**
```json
{
  "email": "john@example.com",
  "password": "password123"
}
```

**Response:**
```json
{
  "auth_token": "eyJhbGciOiJIUzI1NiJ9...",
  "message": "Login successful"
}
```

**HTTPie:**
```bash
http POST localhost:3000/auth/login email="john@example.com" password="password123"
```

---

### 3. GET /auth/logout
Logout

**HTTPie:**
```bash
http GET localhost:3000/auth/logout "Authorization:Bearer YOUR_TOKEN"
```

---

### 4. GET /todos
Λίστα todos

**HTTPie:**
```bash
http GET localhost:3000/todos "Authorization:Bearer YOUR_TOKEN"
```

---

### 5. POST /todos
Δημιουργία todo

**HTTPie:**
```bash
http POST localhost:3000/todos title="Complete API" "Authorization:Bearer YOUR_TOKEN"
```

---

### 6. GET /todos/:id
Εμφάνιση todo

**HTTPie:**
```bash
http GET localhost:3000/todos/1 "Authorization:Bearer YOUR_TOKEN"
```

---

### 7. PUT /todos/:id
Ενημέρωση todo

**HTTPie:**
```bash
http PUT localhost:3000/todos/1 title="Updated" "Authorization:Bearer YOUR_TOKEN"
```

---

### 8. DELETE /todos/:id
Διαγραφή todo

**HTTPie:**
```bash
http DELETE localhost:3000/todos/1 "Authorization:Bearer YOUR_TOKEN"
```

---

### 9. GET /todos/:id/items/:iid
Εμφάνιση item

**HTTPie:**
```bash
http GET localhost:3000/todos/1/items/1 "Authorization:Bearer YOUR_TOKEN"
```

---

### 10. POST /todos/:id/items
Δημιουργία item

**HTTPie:**
```bash
http POST localhost:3000/todos/1/items name="Write tests" done:=false "Authorization:Bearer YOUR_TOKEN"
```

---

### 11. PUT /todos/:id/items/:iid
Ενημέρωση item

**HTTPie:**
```bash
http PUT localhost:3000/todos/1/items/1 done:=true "Authorization:Bearer YOUR_TOKEN"
```

---

### 12. DELETE /todos/:id/items/:iid
Διαγραφή item

**HTTPie:**
```bash
http DELETE localhost:3000/todos/1/items/1 "Authorization:Bearer YOUR_TOKEN"
```

---

## Status Codes

- 200: OK
- 201: Created
- 204: No Content
- 401: Unauthorized
- 404: Not Found
- 422: Validation Error

---

## Παράδειγμα Χρήσης

```bash
# 1. Signup
http POST localhost:3000/signup name="John" email="john@test.com" password="password123"

# 2. Login (save token)
http POST localhost:3000/auth/login email="john@test.com" password="password123"

# 3. Create todo
http POST localhost:3000/todos title="My Todo" "Authorization:Bearer TOKEN"

# 4. Add item
http POST localhost:3000/todos/1/items name="Task 1" done:=false "Authorization:Bearer TOKEN"

# 5. List todos
http GET localhost:3000/todos "Authorization:Bearer TOKEN"
```
