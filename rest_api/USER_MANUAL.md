# REST API — Todo Management — User Manual

Εγχειρίδιο χρήσης (OpenAPI / Swagger Style) για το **REST API** — Todo Management.

---

## Overview

| Field | Value |
|-------|-------|
| **Title** | Todo Management REST API |
| **Version** | 1.0.0 |
| **Base URL** | `http://localhost:3000` |
| **Description** | RESTful API for managing Todo lists with nested Items, built with Ruby on Rails 8 (API mode) |
| **Authentication** | Token-based (Bearer Token in `Authorization` header) |
| **Content-Type** | `application/json` |

---

## Table of Contents

1. [Getting Started](#1-getting-started)
2. [Authentication](#2-authentication)
3. [Endpoints](#3-endpoints)
   - [POST /signup](#31-post-signup)
   - [POST /auth/login](#32-post-authlogin)
   - [GET /auth/logout](#33-get-authlogout)
   - [GET /todos](#34-get-todos)
   - [POST /todos](#35-post-todos)
   - [GET /todos/{id}](#36-get-todosid)
   - [PUT /todos/{id}](#37-put-todosid)
   - [DELETE /todos/{id}](#38-delete-todosid)
   - [GET /todos/{todo_id}/items/{id}](#39-get-todostodo_iditemsid)
   - [POST /todos/{todo_id}/items](#310-post-todostodo_iditems)
   - [PUT /todos/{todo_id}/items/{id}](#311-put-todostodo_iditemsid)
   - [DELETE /todos/{todo_id}/items/{id}](#312-delete-todostodo_iditemsid)
4. [Schemas](#4-schemas)
5. [Error Handling](#5-error-handling)
6. [Usage Example](#6-usage-example)

---

## 1. Getting Started

### Installation

```bash
cd rest_api
bundle install
rails db:create db:migrate
```

### Run Server

```bash
rails server
```

The API will be available at `http://localhost:3000`.

### Run Tests

```bash
bundle exec rspec
```

---

## 2. Authentication

All endpoints (except `/signup` and `/auth/login`) require a valid **Bearer Token** in the `Authorization` header.

```
Authorization: Bearer <auth_token>
```

The token is generated automatically upon user registration and returned upon successful login.

### Security Scheme

| Property | Value |
|----------|-------|
| **Type** | HTTP |
| **Scheme** | Bearer |
| **Header** | `Authorization` |
| **Format** | `Bearer <token>` |

---

## 3. Endpoints

---

### 3.1 POST /signup

> Create a new user account.

**Authentication:** Not required

#### Request Body

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `name` | string | ✅ | User's display name |
| `email` | string | ✅ | Unique email address |
| `password` | string | ✅ | Account password |
| `password_confirmation` | string | ❌ | Password confirmation |

#### Request Example

```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password123"
}
```

#### Response `201 Created`

```json
{
  "message": "Account created successfully",
  "auth_token": "a1b2c3d4e5f6g7h8i9j0..."
}
```

#### Errors

| Status | Description |
|--------|-------------|
| `422` | Validation Error — missing fields, duplicate email |

#### HTTPie

```bash
http POST localhost:3000/signup name="John Doe" email="john@example.com" password="password123"
```

#### cURL

```bash
curl -X POST http://localhost:3000/signup \
  -H "Content-Type: application/json" \
  -d '{"name":"John Doe","email":"john@example.com","password":"password123"}'
```

---

### 3.2 POST /auth/login

> Authenticate a user and retrieve the auth token.

**Authentication:** Not required

#### Request Body

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `email` | string | ✅ | User's email |
| `password` | string | ✅ | User's password |

#### Request Example

```json
{
  "email": "john@example.com",
  "password": "password123"
}
```

#### Response `200 OK`

```json
{
  "auth_token": "a1b2c3d4e5f6g7h8i9j0...",
  "message": "Login successful"
}
```

#### Errors

| Status | Description |
|--------|-------------|
| `401` | Unauthorized — invalid email or password |

#### HTTPie

```bash
http POST localhost:3000/auth/login email="john@example.com" password="password123"
```

#### cURL

```bash
curl -X POST http://localhost:3000/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"john@example.com","password":"password123"}'
```

---

### 3.3 GET /auth/logout

> Logout the current user (client-side token discard).

**Authentication:** 🔒 Required

#### Response `200 OK`

```json
{
  "message": "Logout successful. Please discard your authentication token."
}
```

#### HTTPie

```bash
http GET localhost:3000/auth/logout "Authorization:Bearer YOUR_TOKEN"
```

#### cURL

```bash
curl -X GET http://localhost:3000/auth/logout \
  -H "Authorization: Bearer YOUR_TOKEN"
```

---

### 3.4 GET /todos

> List all todos belonging to the authenticated user.

**Authentication:** 🔒 Required

#### Response `200 OK`

```json
[
  {
    "id": 1,
    "title": "Complete Project",
    "created_by_id": 1,
    "created_at": "2026-02-13T20:00:00.000Z",
    "updated_at": "2026-02-13T20:00:00.000Z",
    "items": [
      {
        "id": 1,
        "name": "Write tests",
        "done": false,
        "todo_id": 1,
        "created_at": "2026-02-13T20:00:00.000Z",
        "updated_at": "2026-02-13T20:00:00.000Z"
      }
    ]
  }
]
```

#### HTTPie

```bash
http GET localhost:3000/todos "Authorization:Bearer YOUR_TOKEN"
```

#### cURL

```bash
curl -X GET http://localhost:3000/todos \
  -H "Authorization: Bearer YOUR_TOKEN"
```

---

### 3.5 POST /todos

> Create a new todo.

**Authentication:** 🔒 Required

#### Request Body

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `title` | string | ✅ | Title of the todo |

#### Request Example

```json
{
  "title": "Complete API Documentation"
}
```

#### Response `201 Created`

```json
{
  "id": 1,
  "title": "Complete API Documentation",
  "created_by_id": 1,
  "created_at": "2026-02-13T20:00:00.000Z",
  "updated_at": "2026-02-13T20:00:00.000Z"
}
```

#### Errors

| Status | Description |
|--------|-------------|
| `422` | Validation Error — title is blank |

#### HTTPie

```bash
http POST localhost:3000/todos title="Complete API Documentation" "Authorization:Bearer YOUR_TOKEN"
```

#### cURL

```bash
curl -X POST http://localhost:3000/todos \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"title":"Complete API Documentation"}'
```

---

### 3.6 GET /todos/{id}

> Retrieve a specific todo with its items.

**Authentication:** 🔒 Required

#### Path Parameters

| Parameter | Type | Description |
|-----------|------|-------------|
| `id` | integer | Todo ID |

#### Response `200 OK`

```json
{
  "id": 1,
  "title": "Complete Project",
  "created_by_id": 1,
  "created_at": "2026-02-13T20:00:00.000Z",
  "updated_at": "2026-02-13T20:00:00.000Z",
  "items": [
    {
      "id": 1,
      "name": "Write tests",
      "done": false,
      "todo_id": 1,
      "created_at": "2026-02-13T20:00:00.000Z",
      "updated_at": "2026-02-13T20:00:00.000Z"
    }
  ]
}
```

#### Errors

| Status | Description |
|--------|-------------|
| `404` | Todo not found |

#### HTTPie

```bash
http GET localhost:3000/todos/1 "Authorization:Bearer YOUR_TOKEN"
```

#### cURL

```bash
curl -X GET http://localhost:3000/todos/1 \
  -H "Authorization: Bearer YOUR_TOKEN"
```

---

### 3.7 PUT /todos/{id}

> Update a specific todo.

**Authentication:** 🔒 Required

#### Path Parameters

| Parameter | Type | Description |
|-----------|------|-------------|
| `id` | integer | Todo ID |

#### Request Body

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `title` | string | ✅ | New title |

#### Request Example

```json
{
  "title": "Updated Todo Title"
}
```

#### Response `200 OK`

```json
{
  "id": 1,
  "title": "Updated Todo Title",
  "created_by_id": 1,
  "created_at": "2026-02-13T20:00:00.000Z",
  "updated_at": "2026-02-13T20:05:00.000Z"
}
```

#### Errors

| Status | Description |
|--------|-------------|
| `404` | Todo not found |
| `422` | Validation Error |

#### HTTPie

```bash
http PUT localhost:3000/todos/1 title="Updated Todo Title" "Authorization:Bearer YOUR_TOKEN"
```

#### cURL

```bash
curl -X PUT http://localhost:3000/todos/1 \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"title":"Updated Todo Title"}'
```

---

### 3.8 DELETE /todos/{id}

> Delete a specific todo and all its associated items.

**Authentication:** 🔒 Required

#### Path Parameters

| Parameter | Type | Description |
|-----------|------|-------------|
| `id` | integer | Todo ID |

#### Response `204 No Content`

No response body.

#### Errors

| Status | Description |
|--------|-------------|
| `404` | Todo not found |

#### HTTPie

```bash
http DELETE localhost:3000/todos/1 "Authorization:Bearer YOUR_TOKEN"
```

#### cURL

```bash
curl -X DELETE http://localhost:3000/todos/1 \
  -H "Authorization: Bearer YOUR_TOKEN"
```

---

### 3.9 GET /todos/{todo_id}/items/{id}

> Retrieve a specific item from a todo.

**Authentication:** 🔒 Required

#### Path Parameters

| Parameter | Type | Description |
|-----------|------|-------------|
| `todo_id` | integer | Parent Todo ID |
| `id` | integer | Item ID |

#### Response `200 OK`

```json
{
  "id": 1,
  "name": "Write tests",
  "done": false,
  "todo_id": 1,
  "created_at": "2026-02-13T20:00:00.000Z",
  "updated_at": "2026-02-13T20:00:00.000Z"
}
```

#### Errors

| Status | Description |
|--------|-------------|
| `404` | Todo or Item not found |

#### HTTPie

```bash
http GET localhost:3000/todos/1/items/1 "Authorization:Bearer YOUR_TOKEN"
```

#### cURL

```bash
curl -X GET http://localhost:3000/todos/1/items/1 \
  -H "Authorization: Bearer YOUR_TOKEN"
```

---

### 3.10 POST /todos/{todo_id}/items

> Create a new item within a todo.

**Authentication:** 🔒 Required

#### Path Parameters

| Parameter | Type | Description |
|-----------|------|-------------|
| `todo_id` | integer | Parent Todo ID |

#### Request Body

| Field | Type | Required | Default | Description |
|-------|------|----------|---------|-------------|
| `name` | string | ✅ | — | Item name |
| `done` | boolean | ❌ | `false` | Completion status |

#### Request Example

```json
{
  "name": "Write unit tests",
  "done": false
}
```

#### Response `201 Created`

```json
{
  "id": 1,
  "name": "Write unit tests",
  "done": false,
  "todo_id": 1,
  "created_at": "2026-02-13T20:00:00.000Z",
  "updated_at": "2026-02-13T20:00:00.000Z"
}
```

#### Errors

| Status | Description |
|--------|-------------|
| `404` | Parent todo not found |
| `422` | Validation Error — name is blank |

#### HTTPie

```bash
http POST localhost:3000/todos/1/items name="Write unit tests" done:=false "Authorization:Bearer YOUR_TOKEN"
```

#### cURL

```bash
curl -X POST http://localhost:3000/todos/1/items \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"name":"Write unit tests","done":false}'
```

---

### 3.11 PUT /todos/{todo_id}/items/{id}

> Update an existing item.

**Authentication:** 🔒 Required

#### Path Parameters

| Parameter | Type | Description |
|-----------|------|-------------|
| `todo_id` | integer | Parent Todo ID |
| `id` | integer | Item ID |

#### Request Body

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `name` | string | ❌ | Updated item name |
| `done` | boolean | ❌ | Updated completion status |

#### Request Example

```json
{
  "done": true
}
```

#### Response `200 OK`

```json
{
  "id": 1,
  "name": "Write unit tests",
  "done": true,
  "todo_id": 1,
  "created_at": "2026-02-13T20:00:00.000Z",
  "updated_at": "2026-02-13T20:10:00.000Z"
}
```

#### Errors

| Status | Description |
|--------|-------------|
| `404` | Todo or Item not found |
| `422` | Validation Error |

#### HTTPie

```bash
http PUT localhost:3000/todos/1/items/1 done:=true "Authorization:Bearer YOUR_TOKEN"
```

#### cURL

```bash
curl -X PUT http://localhost:3000/todos/1/items/1 \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"done":true}'
```

---

### 3.12 DELETE /todos/{todo_id}/items/{id}

> Delete a specific item from a todo.

**Authentication:** 🔒 Required

#### Path Parameters

| Parameter | Type | Description |
|-----------|------|-------------|
| `todo_id` | integer | Parent Todo ID |
| `id` | integer | Item ID |

#### Response `204 No Content`

No response body.

#### Errors

| Status | Description |
|--------|-------------|
| `404` | Todo or Item not found |

#### HTTPie

```bash
http DELETE localhost:3000/todos/1/items/1 "Authorization:Bearer YOUR_TOKEN"
```

#### cURL

```bash
curl -X DELETE http://localhost:3000/todos/1/items/1 \
  -H "Authorization: Bearer YOUR_TOKEN"
```

---

## 4. Schemas

### User

| Field | Type | Description |
|-------|------|-------------|
| `id` | integer | Unique identifier |
| `name` | string | User's display name |
| `email` | string | Unique email address |
| `password_digest` | string | Bcrypt hashed password (not exposed) |
| `auth_token` | string | Authentication token |
| `created_at` | datetime | Creation timestamp |
| `updated_at` | datetime | Last update timestamp |

### Todo

| Field | Type | Description |
|-------|------|-------------|
| `id` | integer | Unique identifier |
| `title` | string | Todo title (required) |
| `created_by_id` | integer | Foreign key → User |
| `items` | array\<Item\> | Nested items (included on GET) |
| `created_at` | datetime | Creation timestamp |
| `updated_at` | datetime | Last update timestamp |

### Item

| Field | Type | Description |
|-------|------|-------------|
| `id` | integer | Unique identifier |
| `name` | string | Item name (required) |
| `done` | boolean | Completion status (default: `false`) |
| `todo_id` | integer | Foreign key → Todo |
| `created_at` | datetime | Creation timestamp |
| `updated_at` | datetime | Last update timestamp |

---

## 5. Error Handling

All errors are returned in JSON format.

### Error Response Format

```json
{
  "message": "Error description"
}
```

### HTTP Status Codes

| Status Code | Description | When |
|-------------|-------------|------|
| `200` | OK | Successful GET/PUT request |
| `201` | Created | Successful POST (resource created) |
| `204` | No Content | Successful DELETE |
| `401` | Unauthorized | Missing/Invalid token, invalid credentials |
| `404` | Not Found | Resource doesn't exist or doesn't belong to user |
| `422` | Unprocessable Entity | Validation error, missing required fields |

### Common Error Scenarios

#### Missing Authorization Token
```json
{
  "message": "Not Authorized"
}
```
**Status:** `401 Unauthorized`

#### Resource Not Found
```json
{
  "message": "Couldn't find Todo with 'id'=999"
}
```
**Status:** `404 Not Found`

#### Validation Error
```json
{
  "message": "Validation failed: Title can't be blank"
}
```
**Status:** `422 Unprocessable Entity`

#### Invalid Login Credentials
```json
{
  "error": "Invalid credentials"
}
```
**Status:** `401 Unauthorized`

---

## 6. Usage Example

Complete workflow example using **HTTPie**:

```bash
# Step 1: CREATE A NEW ACCOUNT
http POST localhost:3000/signup \
  name="John Doe" \
  email="john@example.com" \
  password="password123"
# → Response: { "message": "Account created successfully", "auth_token": "abc123..." }

# Step 2: LOGIN (get token)
http POST localhost:3000/auth/login \
  email="john@example.com" \
  password="password123"
# → Response: { "auth_token": "abc123...", "message": "Login successful" }

# Step 3: CREATE A TODO
http POST localhost:3000/todos \
  title="My Shopping List" \
  "Authorization:Bearer abc123..."
# → Response: { "id": 1, "title": "My Shopping List", ... }

# Step 4: ADD ITEMS TO THE TODO
http POST localhost:3000/todos/1/items \
  name="Buy milk" done:=false \
  "Authorization:Bearer abc123..."

http POST localhost:3000/todos/1/items \
  name="Buy bread" done:=false \
  "Authorization:Bearer abc123..."

# Step 5: GET TODO WITH ALL ITEMS
http GET localhost:3000/todos/1 \
  "Authorization:Bearer abc123..."
# → Response: { "id": 1, "title": "My Shopping List", "items": [...] }

# Step 6: MARK ITEM AS DONE
http PUT localhost:3000/todos/1/items/1 \
  done:=true \
  "Authorization:Bearer abc123..."

# Step 7: LIST ALL TODOS
http GET localhost:3000/todos \
  "Authorization:Bearer abc123..."

# Step 8: DELETE AN ITEM
http DELETE localhost:3000/todos/1/items/2 \
  "Authorization:Bearer abc123..."

# Step 9: DELETE THE ENTIRE TODO
http DELETE localhost:3000/todos/1 \
  "Authorization:Bearer abc123..."

# Step 10: LOGOUT
http GET localhost:3000/auth/logout \
  "Authorization:Bearer abc123..."
```

The same workflow using **cURL**:

```bash
# Step 1: Signup
curl -X POST http://localhost:3000/signup \
  -H "Content-Type: application/json" \
  -d '{"name":"John Doe","email":"john@example.com","password":"password123"}'

# Step 2: Login
curl -X POST http://localhost:3000/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"john@example.com","password":"password123"}'

# Step 3: Create Todo
curl -X POST http://localhost:3000/todos \
  -H "Authorization: Bearer abc123..." \
  -H "Content-Type: application/json" \
  -d '{"title":"My Shopping List"}'

# Step 4: Add Item
curl -X POST http://localhost:3000/todos/1/items \
  -H "Authorization: Bearer abc123..." \
  -H "Content-Type: application/json" \
  -d '{"name":"Buy milk","done":false}'

# Step 5: Get Todo
curl -X GET http://localhost:3000/todos/1 \
  -H "Authorization: Bearer abc123..."

# Step 6: Mark Done
curl -X PUT http://localhost:3000/todos/1/items/1 \
  -H "Authorization: Bearer abc123..." \
  -H "Content-Type: application/json" \
  -d '{"done":true}'

# Step 7: Delete Todo
curl -X DELETE http://localhost:3000/todos/1 \
  -H "Authorization: Bearer abc123..."
```
