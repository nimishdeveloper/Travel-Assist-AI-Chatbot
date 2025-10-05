@echo off
echo ========================================
echo Travel Assist AI Chatbot
echo ========================================
echo.

REM Check if .env file exists
if not exist .env (
    echo ERROR: .env file not found!
    echo.
    echo Please create a .env file with your Google Gemini API key.
    echo You can copy .env.example and add your API key:
    echo.
    echo     copy .env.example .env
    echo.
    echo Then edit .env and add your Google Gemini API key.
    echo Get your key from: https://makersuite.google.com/app/apikey
    echo.
    pause
    exit /b 1
)

echo Checking dependencies...
pip show flask >nul 2>&1
if errorlevel 1 (
    echo Installing dependencies...
    pip install -r requirements.txt
    if errorlevel 1 (
        echo ERROR: Failed to install dependencies
        pause
        exit /b 1
    )
)

echo.
echo Starting Flask application...
echo.
echo The chatbot will be available at: http://localhost:5000
echo Press Ctrl+C to stop the server
echo.
python app.py
