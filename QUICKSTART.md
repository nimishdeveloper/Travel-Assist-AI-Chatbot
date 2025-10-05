# Quick Start Guide

## 🚀 Get Started in 3 Steps

### Step 1: Install Dependencies
```bash
pip install -r requirements.txt
```

### Step 2: Set Up Your API Key
1. Copy the example environment file:
   ```bash
   copy .env.example .env
   ```

2. Get your Google Gemini API key from: https://makersuite.google.com/app/apikey

3. Edit `.env` and replace `your_google_api_key_here` with your actual API key:
   ```
   GOOGLE_API_KEY=your-actual-key-here
   ```

### Step 3: Run the Application
**Option A - Using the batch file (Windows):**
```bash
run.bat
```

**Option B - Using Python directly:**
```bash
python app.py
```

### Step 4: Open Your Browser
Navigate to: **http://localhost:5000**

---

## 🎯 Test the Chatbot

Try this conversation to get a successful recommendation:

1. **Bot:** "Welcome! How can I help you plan your holiday?"
2. **You:** "I want to visit Gangtok"
3. **Bot:** "For what duration would you like to visit Gangtok?"
4. **You:** "7 nights"
5. **Bot:** "Which package would you like? Standard, Premium, Deluxe, or Luxury?"
6. **You:** "Deluxe"
7. **Bot:** "Which city will you be starting from - New Delhi or Mumbai?"
8. **You:** "New Delhi"
9. **Bot:** "What is your per person budget?"
10. **You:** "36000 INR"
11. **Bot:** "Thank you for providing all the information. Kindly wait, while I fetch the holidays:"
12. **You:** "ok"

The bot will then show you matching holiday packages!

---

## ⚠️ Important Notes

- **Supported Origin Cities:** Only New Delhi or Mumbai
- **Minimum Budget:** 6500 INR per person
- **Dataset:** Contains 4 sample holiday packages
- **API Costs:** Each conversation uses Google Gemini API quota (free tier available)

---

## 🔧 Troubleshooting

**Problem:** "Module not found" error  
**Solution:** Run `pip install -r requirements.txt`

**Problem:** "Google API key not found"  
**Solution:** Make sure `.env` file exists and contains your GOOGLE_API_KEY

**Problem:** Timeout errors  
**Solution:** Check your internet connection and try again

---

For detailed information, see [SETUP.md](SETUP.md)
