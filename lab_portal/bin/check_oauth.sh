#!/bin/bash

# Script για έλεγχο του Google OAuth2 setup
echo "=================================="
echo "Google OAuth2 Configuration Check"
echo "=================================="
echo ""

# Check if .env file exists
if [ ! -f .env ]; then
    echo "❌ ERROR: .env file not found!"
    echo "   Create a .env file with:"
    echo "   GOOGLE_CLIENT_ID=your_client_id"
    echo "   GOOGLE_CLIENT_SECRET=your_client_secret"
    exit 1
fi

echo "✅ .env file found"

# Check if credentials are set
if grep -q "GOOGLE_CLIENT_ID=" .env && grep -q "GOOGLE_CLIENT_SECRET=" .env; then
    echo "✅ Google credentials found in .env"
    
    # Display credentials (masked)
    CLIENT_ID=$(grep "GOOGLE_CLIENT_ID=" .env | cut -d '=' -f2)
    CLIENT_SECRET=$(grep "GOOGLE_CLIENT_SECRET=" .env | cut -d '=' -f2)
    
    if [ -n "$CLIENT_ID" ] && [ "$CLIENT_ID" != "your_google_client_id" ]; then
        echo "   Client ID: ${CLIENT_ID:0:10}...${CLIENT_ID: -10}"
    else
        echo "❌ GOOGLE_CLIENT_ID is not set or uses placeholder value"
    fi
    
    if [ -n "$CLIENT_SECRET" ] && [ "$CLIENT_SECRET" != "your_google_client_secret" ]; then
        echo "   Client Secret: ${CLIENT_SECRET:0:6}...${CLIENT_SECRET: -6}"
    else
        echo "❌ GOOGLE_CLIENT_SECRET is not set or uses placeholder value"
    fi
else
    echo "❌ Google credentials NOT found in .env"
    exit 1
fi

echo ""

# Check if omniauth gems are installed
echo "Checking gems..."
if bundle list | grep -q "omniauth-google-oauth2"; then
    echo "✅ omniauth-google-oauth2 gem installed"
else
    echo "❌ omniauth-google-oauth2 gem NOT installed"
    echo "   Run: bundle install"
fi

if bundle list | grep -q "omniauth-rails_csrf_protection"; then
    echo "✅ omniauth-rails_csrf_protection gem installed"
else
    echo "❌ omniauth-rails_csrf_protection gem NOT installed"
    echo "   Run: bundle install"
fi

echo ""

# Check initializer file
if [ -f config/initializers/omniauth.rb ]; then
    echo "✅ omniauth.rb initializer found"
    
    if grep -q "allowed_request_methods = \[:post\]" config/initializers/omniauth.rb; then
        echo "✅ CSRF protection configured correctly (POST only)"
    else
        echo "⚠️  CSRF protection might not be configured correctly"
    fi
else
    echo "❌ omniauth.rb initializer NOT found"
fi

echo ""

# Check devise configuration
if grep -q "config.omniauth :google_oauth2" config/initializers/devise.rb; then
    echo "✅ Google OAuth2 configured in devise.rb"
else
    echo "❌ Google OAuth2 NOT configured in devise.rb"
fi

echo ""
echo "=================================="
echo "Next steps:"
echo "=================================="
echo "1. Restart your Rails server:"
echo "   rails server"
echo ""
echo "2. Visit: http://localhost:3000/users/sign_in"
echo ""
echo "3. Click 'Sign in with Google Oauth2'"
echo ""
echo "4. If you see errors, check:"
echo "   - Google Cloud Console redirect URIs"
echo "   - OAuth consent screen configuration"
echo "   - Rails log file: tail -f log/development.log"
echo ""
echo "For detailed troubleshooting, see: oauth2_fix_guide.md"
