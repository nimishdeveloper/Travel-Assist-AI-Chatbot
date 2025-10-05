# Deployment Guide - Travel Assist AI Chatbot

This guide covers multiple deployment options for your Travel Assist AI chatbot.

---

## Table of Contents
1. [Local Network Deployment](#local-network-deployment)
2. [Cloud Deployment Options](#cloud-deployment-options)
   - [Render (Free & Easy)](#1-render-free--easy)
   - [Railway](#2-railway)
   - [PythonAnywhere](#3-pythonanywhere)
   - [Heroku](#4-heroku)
   - [Google Cloud Run](#5-google-cloud-run)
3. [Production Best Practices](#production-best-practices)

---

## Local Network Deployment

### Access from Other Devices on Your Network

The app is already configured to run on `0.0.0.0:5000`, which means it's accessible from other devices on your local network.

**Steps:**

1. **Find your local IP address:**
   ```powershell
   ipconfig
   ```
   Look for "IPv4 Address" (e.g., `192.168.1.100`)

2. **Make sure the app is running:**
   ```bash
   python app.py
   ```

3. **Access from other devices:**
   - On your phone/tablet/other computer, open browser
   - Go to: `http://YOUR_IP_ADDRESS:5000`
   - Example: `http://192.168.1.100:5000`

**Note:** Both devices must be on the same WiFi network.

---

## Cloud Deployment Options

### 1. Render (Free & Easy) ⭐ RECOMMENDED

**Pros:** Free tier, easy setup, automatic HTTPS, no credit card required

**Steps:**

1. **Prepare your repository:**
   - Push your code to GitHub (create a new repository)
   - Make sure `.env` is in `.gitignore` (already done)

2. **Create `render.yaml`:**
   Already created (see below)

3. **Deploy on Render:**
   - Go to https://render.com
   - Sign up with GitHub
   - Click "New +" → "Web Service"
   - Connect your GitHub repository
   - Render will auto-detect Flask
   - Add environment variable: `GOOGLE_API_KEY` = your API key
   - Click "Create Web Service"

4. **Your app will be live at:**
   `https://your-app-name.onrender.com`

---

### 2. Railway

**Pros:** Free $5 credit monthly, easy deployment, automatic HTTPS

**Steps:**

1. **Push code to GitHub**

2. **Deploy:**
   - Go to https://railway.app
   - Sign up with GitHub
   - Click "New Project" → "Deploy from GitHub repo"
   - Select your repository
   - Add environment variable: `GOOGLE_API_KEY`
   - Railway will auto-deploy

3. **Generate domain:**
   - Go to Settings → Generate Domain
   - Your app will be live at: `https://your-app.up.railway.app`

---

### 3. PythonAnywhere

**Pros:** Free tier available, Python-focused, easy to use

**Steps:**

1. **Sign up:**
   - Go to https://www.pythonanywhere.com
   - Create free account

2. **Upload files:**
   - Go to "Files" tab
   - Upload your project files
   - Or use Git to clone your repository

3. **Install dependencies:**
   - Go to "Consoles" → Start a Bash console
   ```bash
   pip install --user -r requirements.txt
   ```

4. **Configure Web App:**
   - Go to "Web" tab → "Add a new web app"
   - Choose Flask
   - Set source code path
   - Set WSGI configuration file
   - Add environment variable in WSGI file

5. **Your app will be at:**
   `https://yourusername.pythonanywhere.com`

---

### 4. Heroku

**Pros:** Popular, reliable, good documentation

**Steps:**

1. **Install Heroku CLI:**
   Download from https://devcenter.heroku.com/articles/heroku-cli

2. **Prepare files:**
   - `Procfile` (already created)
   - `runtime.txt` (already created)

3. **Deploy:**
   ```bash
   heroku login
   heroku create your-app-name
   heroku config:set GOOGLE_API_KEY=your_api_key_here
   git push heroku main
   ```

4. **Your app will be at:**
   `https://your-app-name.herokuapp.com`

**Note:** Heroku no longer has a free tier, starts at $5/month

---

### 5. Google Cloud Run

**Pros:** Serverless, scales automatically, free tier available

**Steps:**

1. **Install Google Cloud CLI:**
   Download from https://cloud.google.com/sdk/docs/install

2. **Create Dockerfile:**
   Already created (see below)

3. **Deploy:**
   ```bash
   gcloud init
   gcloud run deploy travel-assist-ai --source .
   ```

4. **Set environment variable:**
   - In Cloud Console, go to Cloud Run
   - Select your service → Edit & Deploy New Revision
   - Add environment variable: `GOOGLE_API_KEY`

---

## Production Best Practices

### 1. Security

**Update `app.py` for production:**
```python
if __name__ == '__main__':
    # Production settings
    app.run(
        debug=False,  # Disable debug mode
        host="0.0.0.0",
        port=int(os.environ.get("PORT", 5000))
    )
```

### 2. Use Production WSGI Server

Install Gunicorn (already in requirements):
```bash
gunicorn app:app
```

### 3. Environment Variables

Never commit `.env` file. Always use platform's environment variable settings.

### 4. Error Logging

Add logging for production:
```python
import logging
logging.basicConfig(level=logging.INFO)
```

### 5. Rate Limiting

Consider adding rate limiting to prevent API abuse:
```bash
pip install flask-limiter
```

---

## Quick Deploy Checklist

- [ ] Code pushed to GitHub
- [ ] `.env` in `.gitignore`
- [ ] `requirements.txt` up to date
- [ ] Production files created (Procfile, Dockerfile, etc.)
- [ ] Debug mode disabled
- [ ] Environment variables configured on platform
- [ ] Test the deployed app
- [ ] Monitor API usage

---

## Monitoring & Maintenance

### Check API Usage
- Google AI Studio: https://makersuite.google.com
- Monitor your Gemini API quota

### Update Dependencies
```bash
pip install --upgrade -r requirements.txt
```

### Backup
- Regularly backup your `.env` file (securely)
- Keep your code in version control (GitHub)

---

## Troubleshooting Deployment

### Issue: App crashes on startup
**Solution:** Check logs for errors, verify environment variables

### Issue: Static files not loading
**Solution:** Check static file paths, ensure `static/` folder is deployed

### Issue: API key not working
**Solution:** Verify environment variable name is `GOOGLE_API_KEY`

### Issue: Port binding error
**Solution:** Use `PORT` environment variable from platform

---

## Cost Estimates

| Platform | Free Tier | Paid Tier |
|----------|-----------|-----------|
| Render | 750 hours/month | $7/month |
| Railway | $5 credit/month | Pay as you go |
| PythonAnywhere | Limited | $5/month |
| Heroku | None | $5-7/month |
| Google Cloud Run | 2M requests/month | Pay as you go |

**Gemini API:** Free tier with generous limits, then pay per use

---

## Next Steps

1. Choose a deployment platform
2. Follow the specific guide above
3. Test your deployed app
4. Share the URL with users!

For detailed platform-specific help, see their official documentation.
