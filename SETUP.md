# Setup Instructions for Travel Assist AI Chatbot

## Prerequisites
- Python 3.8 or higher
- Google Gemini API Key (get one from https://makersuite.google.com/app/apikey)

## Installation Steps

### 1. Install Dependencies
Open a terminal in the project directory and run:
```bash
pip install -r requirements.txt
```

### 2. Configure Google Gemini API Key
Create a `.env` file in the project root directory:
```bash
copy .env.example .env
```

Then edit the `.env` file and add your Google Gemini API key:
```
GOOGLE_API_KEY=your-actual-api-key-here
```

**Important:** Never commit your `.env` file to version control. It's already added to `.gitignore`.

### 3. Verify Data File
Ensure `HolidayData2.csv` is present in the project directory.

### 4. Run the Application
Start the Flask server:
```bash
python app.py
```

The application will start on `http://0.0.0.0:5000` (accessible at `http://localhost:5000`)

### 5. Access the Chatbot
Open your web browser and navigate to:
```
http://localhost:5000
```

## Testing the Chatbot

### Positive Test Scenario
To test a successful holiday recommendation, use these values:
- **Destination:** Gangtok
- **Duration:** 7 nights
- **Package:** Deluxe
- **Origin:** New Delhi
- **Budget:** 36000 INR

### Notes
- The chatbot only supports origin cities: **New Delhi** or **Mumbai**
- Minimum budget is **6500 INR**
- The dataset contains only 4 holiday packages for demonstration purposes
- After providing all details, type "ok" when prompted to fetch results

## Troubleshooting

### Issue: Gemini API Timeout Error
If you encounter timeout errors:
- Check your internet connection
- Verify your Google Gemini API key is valid
- Try again after a few moments

### Issue: Module Not Found
If you get import errors:
```bash
pip install -r requirements.txt --upgrade
```

### Issue: API Key Error
Ensure:
1. Your `.env` file exists in the project root
2. The API key is correctly formatted
3. The API key is valid and active

## API Changes
This codebase has been updated to use Google Gemini API:
- Replaced OpenAI API with Google Generative AI (Gemini)
- Using `gemini-pro` model for all text generation tasks
- Implemented custom message formatting for Gemini's API structure
- Simplified moderation check (Gemini has built-in safety features)
