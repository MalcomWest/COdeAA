#!/bin/bash

echo "Personal Climate Compass - Environment Setup"
echo "============================================="
echo ""
echo "This script will create a .env file for your Weather API key."
echo ""

# Check if .env already exists
if [ -f .env ]; then
    echo "⚠️  .env file already exists!"
    read -p "Do you want to overwrite it? (y/n): " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Setup cancelled."
        exit 0
    fi
fi

# Prompt for API key
echo "Please enter your Weather API key."
echo "You can get a free API key from: https://www.weatherapi.com/"
echo ""
read -p "Weather API Key: " API_KEY

# Validate input
if [ -z "$API_KEY" ]; then
    echo "❌ Error: API key cannot be empty"
    exit 1
fi

# Create .env file
echo "WEATHER_API_KEY=$API_KEY" > .env

echo ""
echo "✅ .env file created successfully!"
echo ""
echo "The file contains:"
echo "  WEATHER_API_KEY=$API_KEY"
echo ""
echo "You can now run 'npm run dev' to start the application."
echo ""
echo "Note: The .env file is git-ignored for security."
