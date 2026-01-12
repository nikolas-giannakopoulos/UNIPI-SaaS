# Lab Portal - Διαχείριση Portal Εργαστηριακών Ασκήσεων

A comprehensive web application for managing lab exercises and forming work groups. Built with Ruby on Rails 8.

## Features ✨

### ✅ Implemented Core Features

1. **User Authentication & Authorization**
   - Local authentication (email/password) via Devise
   - OAuth login with Google
   - User profiles with avatars and bio

2. **Posts Management**
   - Create, edit, and delete posts
   - Categorize posts (multiple categories per post)
   - Search posts by keywords
   - Filter posts by category
   - View posts feed

3. **Contacts/Friendships System**  
   - Search for users
   - Send friend requests
   - Accept/reject friend requests
   - View friends list
   - Remove friendships

4. **Direct Messaging**
   - One-to-one private conversations
   - Group conversations (multiple participants)
   - Real-time message delivery via Action Cable
   - Message history

5. **Notifications System**
   - Real-time notifications via Action Cable
   - Friend request notifications
   - Friend acceptance notifications
   - New message notifications
   - Notification badge with unread count
   - Mark as read functionality

## Tech Stack 🛠️

- **Framework:** Ruby on Rails 8.1.2
- **Database:** SQLite3 (development), PostgreSQL recommended for production
- **Frontend:** Hotwire (Turbo + Stimulus), Importmap
- **Authentication:** Devise + OmniAuth
- **Real-time:** Action Cable (WebSockets)
- **Deployment:** Kamal (Docker)

## Project Structure 📁

```
lab_portal/
├── app/
│   ├── models/
│   │   ├── user.rb                    # User model with Devise & OAuth
│   │   ├── post.rb                    # Post model with categories
│   │   ├── category.rb                # Category model
│   │   ├── post_category.rb           # Join table for posts/categories
│   │   ├── friendship.rb              # Friendship model
│   │   ├── conversation.rb            # Conversation model (1-to-1 & group)
│   │   ├── conversation_participant.rb # Join table for conversations/users
│   │   ├── message.rb                 # Message model
│   │   └── notification.rb            # Notification model
│   ├── controllers/
│   │   ├── home_controller.rb
│   │   ├── posts_controller.rb
│   │   ├── users_controller.rb
│   │   ├── friendships_controller.rb
│   │   ├── conversations_controller.rb
│   │   ├── messages_controller.rb
│   │   ├── notifications_controller.rb
│   │   └── users/
│   │       ├── registrations_controller.rb
│   │       └── omniauth_callbacks_controller.rb
│   └── views/
│       ├── layouts/
│       │   └── application.html.erb   # Main layout with navigation
│       ├── home/
│       ├── posts/
│       ├── users/
│       ├── friendships/
│       ├── conversations/
│       ├── messages/
│       └── notifications/
├── db/
│   └── migrate/
│       ├── *_devise_create_users.rb
│       ├── *_create_posts.rb
│       ├── *_create_categories.rb
│       ├── *_create_post_categories.rb
│       ├── *_create_friendships.rb
│       ├── *_create_conversations.rb
│       ├── *_create_conversation_participants.rb
│       ├── *_create_messages.rb
│       └── *_create_notifications.rb
└── config/
    ├── routes.rb                      # All routes configured
    └── initializers/
        ├── devise.rb                  # Devise configuration
        └── omniauth.rb                # OmniAuth configuration
```

## Setup Instructions 🚀

### Prerequisites

- Ruby 3.4.8
- Bundler
- Node.js (for JavaScript dependencies)
- SQLite3 (or PostgreSQL for production)

### Installation Steps

1. **Install Ruby** (if not already installed):
   ```bash
   # Using rbenv
   sudo apt update
   sudo apt install rbenv ruby-build
   rbenv install 3.4.8
   rbenv local 3.4.8
   ```

2. **Install Bundler**:
   ```bash
   gem install bundler
   ```

3. **Install Dependencies**:
   ```bash
   cd /home/nikolas/projects/lab_portal
   bundle install
   ```

4. **Setup Database**:
   ```bash
   rails db:create
   rails db:migrate
   ```

5. **Seed Sample Data** (optional):
   ```bash
   rails db:seed
   ```

6. **Setup OAuth Credentials**:
   
   Create a `.env` file in the project root:
   ```bash
   # Google OAuth
   GOOGLE_CLIENT_ID=your_google_client_id_here
   GOOGLE_CLIENT_SECRET=your_google_client_secret_here
   ```

   **How to get OAuth credentials:**
   
   **Google:**
   - Go to [Google Cloud Console](https://console.cloud.google.com/)
   - Create a new project or select existing
   - Enable Google+ API
   - Go to Credentials → Create Credentials → OAuth 2.0 Client ID
   - Set redirect URI: `http://localhost:3000/users/auth/google_oauth2/callback`

7. **Start the Server**:
   ```bash
   rails server
   ```

8. **Visit the Application**:
   Open your browser and go to: `http://localhost:3000`

## Database Schema 📊

### Users
- email, encrypted_password (Devise)
- provider, uid (OAuth)
- name, avatar_url, bio
- interests (array)

### Posts
- title, content
- user_id (foreign key)
- timestamps

### Categories
- name (unique)

### PostCategories (join table)
- post_id, category_id

### Friendships
- initiator_id, receiver_id (both reference users)
- status (enum: pending, accepted, rejected)

### Conversations
- is_group (boolean)
- name (for group chats)

### ConversationParticipants (join table)
- conversation_id, user_id

### Messages
- conversation_id, user_id
- content
- timestamps

### Notifications
- user_id
- notifiable_id, notifiable_type (polymorphic)
- notification_type (enum)
- message, read_at

## TODO - Remaining Work 📝

### Views to Create

The backend is fully implemented. The following views need to be created:

1. **Home Dashboard** (`app/views/home/index.html.erb`)
   - Recent posts
   - Friend activity
   - Quick stats

2. **Posts Views** (`app/views/posts/`)
   - `index.html.erb` - Posts feed with search/filter
   - `show.html.erb` - Individual post
   - `_form.html.erb` - Create/edit form
   - `_post.html.erb` - Post card partial

3. **Users Views** (`app/views/users/`)
   - `index.html.erb` - User search
   - `show.html.erb` - User profile

4. **Friendships Views** (`app/views/friendships/`)
   - `index.html.erb` - Friends list & requests

5. **Conversations Views** (`app/views/conversations/`)
   - `index.html.erb` - Conversations list
   - `show.html.erb` - Message thread
   - `_message.html.erb` - Message partial

6. **Notifications Views** (`app/views/notifications/`)
   - `index.html.erb` - All notifications
   - `_notification.html.erb` - Notification partial

7. **Devise Views**
   ```bash
   rails generate devise:views
   ```
   This will generate all Devise views (sign in, sign up, etc.)

### Styling (CSS)

Create a modern, responsive stylesheet at `app/assets/stylesheets/application.css` with:
- Navigation bar styles
- Post card styles
- Message bubble styles
- Notification dropdown styles
- Button and form styles
- Responsive layout

### JavaScript (Stimulus Controllers)

Create Stimulus controllers for:
- Dropdown menus (notifications, user menu)
- Real-time notifications updates
- Real-time message updates
- Auto-scroll for messages

## Usage Guide 📖

### Creating Posts
1. Sign in to your account
2. Click "Posts" in the navigation
3. Click "New Post"
4. Fill in title, content, and select categories
5. Click "Create Post"

### Adding Contacts
1. Click "People" to search users
2. Find a user and click on their profile
3. Click "Add Contact" to send a friend request
4. The user will receive a notification

### Messaging
1. Go to a friend's profile
2. Click "Send Message"
3. Type your message and press Enter or click Send
4. Messages appear in real-time

### Notifications
- Click the bell icon (🔔) to see recent notifications
- Badge shows unread count
- Click "Mark all read" to clear unread notifications

## Development Notes 🔧

### Running Tests
```bash
rails test
```

### Console
```bash
rails console
```

### Database Management
```bash
# Reset database
rails db:reset

# Rollback last migration
rails db:rollback
```

### Deployment

The app is configured for deployment with Kamal. See `config/deploy.yml` for deployment configuration.

## Contributing 🤝

This is a university project for lab exercise management. Feel free to fork and modify for your own needs.

## License 📄

Educational project - free to use and modify.

---

**Built with ❤️ using Ruby on Rails 8**
