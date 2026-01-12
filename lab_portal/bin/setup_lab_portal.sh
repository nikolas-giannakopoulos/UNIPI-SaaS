#!/bin/bash

# Lab Portal Setup Script
# This script sets up the Ruby environment and installs dependencies

echo "========================================="
echo "Lab Portal Setup Script"
echo "========================================="
echo ""

# Check if Ruby is installed
if ! command -v ruby &> /dev/null; then
    echo "Ruby is not installed. Please install Ruby 3.4.8 first."
    echo ""
    echo "You can install it using rbenv:"
    echo "  1. Install rbenv: sudo apt update && sudo apt install rbenv ruby-build"
    echo "  2. Install Ruby: rbenv install 3.4.8"
    echo "  3. Set local version: rbenv local 3.4.8"
    exit 1
fi

echo "Ruby version: $(ruby --version)"
echo ""

# Install bundler if not already installed
if ! command -v bundle &> /dev/null; then
    echo "Installing Bundler..."
    gem install bundler
    echo ""
fi

# Install dependencies
echo "Installing dependencies..."
bundle install
echo ""

# Setup database
echo "Setting up database..."
rails db:drop db:create db:migrate db:seed
echo ""

# Create some seed data
echo "Creating seed data..."
rails runner "
  # Create categories
  categories = ['Operating Systems', 'Databases', 'Web Development', 'Machine Learning', 'Networks']
  categories.each { |cat| Category.find_or_create_by(name: cat) }
  
  puts 'Seed data created successfully!'
"

echo ""
echo "========================================="
echo "Setup complete!"
echo "========================================="
echo ""
echo "To start the server, run:"
echo "  rails server"
echo ""
echo "Then visit http://localhost:3000"
echo ""
echo "To set up OAuth credentials, create a .env file with:"
echo "  GOOGLE_CLIENT_ID=your_google_client_id"
echo "  GOOGLE_CLIENT_SECRET=your_google_client_secret"
echo "  FACEBOOK_APP_ID=your_facebook_app_id"
echo "  FACEBOOK_APP_SECRET=your_facebook_app_secret"
echo ""
