# Personal Climate Compass

A web application that helps users find destinations matching their ideal weather preferences and health needs. The application analyzes weather data against user-specified criteria (temperature, humidity, wind speed, and respiratory health conditions) to provide personalized climate compatibility recommendations along with travel planning features.

## Quick Setup

### Option 1: Automated Setup (Recommended)

Run the setup script to automatically create the `.env` file with your API key:

**On Mac/Linux:**
```bash
chmod +x setup-env.sh
./setup-env.sh
npm install
npm run dev
```

**On Windows:**
```bash
setup-env.bat
npm install
npm run dev
```

### Option 2: Manual Setup

1. **Install Dependencies**
   ```bash
   npm install
   ```

2. **Create .env file**
   
   Create a file named `.env` in the root directory and add your Weather API key:
   ```
   WEATHER_API_KEY=your_api_key_here
   ```
   
   You can get a free API key from [WeatherAPI.com](https://www.weatherapi.com/)

3. **Start the Application**
   ```bash
   npm run dev
   ```

The application will start on `http://localhost:5000`

## Features

- **Weather Preferences Matching**: Set your ideal temperature, humidity, and wind speed ranges
- **Health Advisory**: Get personalized recommendations based on respiratory conditions
- **7-Day Weather Forecast**: View detailed weather forecasts for any location
- **Compatibility Analysis**: See how well a destination matches your preferences
- **Hotel Search**: Find accommodation options in your chosen location
- **Flight Search**: Search for flights to your destination

## Environment Variables

- `WEATHER_API_KEY` - Your WeatherAPI.com API key (required)
- `DATABASE_URL` - PostgreSQL connection string (optional, uses in-memory storage by default)

## Project Structure

- `/client` - React frontend application
- `/server` - Express.js backend API
- `/shared` - Shared TypeScript schemas and types
- `/attached_assets` - Static assets and images

## API Endpoints

- `GET /api/weather/:location` - Get weather data for a location
- `GET /api/compatibility?location=:location&preferences=:preferences` - Analyze climate compatibility
- `GET /api/hotels/:location` - Get hotel recommendations
- `POST /api/flights` - Search for flights

## Technologies Used

- **Frontend**: React, TypeScript, TanStack Query, Tailwind CSS, shadcn/ui
- **Backend**: Express.js, TypeScript
- **Database**: PostgreSQL with Drizzle ORM
- **Weather Data**: WeatherAPI.com

## Notes

- The `.env` file is git-ignored for security
- When downloading/cloning this project, create your own `.env` file using the template above
- The API key is required for the weather features to work
