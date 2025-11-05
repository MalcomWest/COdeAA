@echo off
echo Personal Climate Compass - Environment Setup
echo =============================================
echo.
echo This script will create a .env file for your Weather API key.
echo.

REM Check if .env already exists
if exist .env (
    echo WARNING: .env file already exists!
    set /p OVERWRITE="Do you want to overwrite it? (y/n): "
    if /i not "%OVERWRITE%"=="y" (
        echo Setup cancelled.
        exit /b 0
    )
)

REM Prompt for API key
echo Please enter your Weather API key.
echo You can get a free API key from: https://www.weatherapi.com/
echo.
set /p API_KEY="Weather API Key: "

REM Validate input
if "%API_KEY%"=="" (
    echo ERROR: API key cannot be empty
    exit /b 1
)

REM Create .env file
echo WEATHER_API_KEY=%API_KEY% > .env

echo.
echo SUCCESS: .env file created successfully!
echo.
echo The file contains:
echo   WEATHER_API_KEY=%API_KEY%
echo.
echo You can now run 'npm run dev' to start the application.
echo.
echo Note: The .env file is git-ignored for security.
pause
