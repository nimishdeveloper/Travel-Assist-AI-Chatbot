# Quick Deploy to Render (Free)

## Step-by-Step Guide

### 1. Prepare Your Code

Your code is already ready! All necessary files are created:
- ✅ `requirements.txt` - Dependencies
- ✅ `render.yaml` - Render configuration
- ✅ `.gitignore` - Protects sensitive files
- ✅ Production-ready `app.py`

### 2. Push to GitHub

If you haven't already:

```bash
# Initialize git (if not done)
git init

# Add all files
git add .

# Commit
git commit -m "Initial commit - Travel Assist AI Chatbot"

# Create a new repository on GitHub, then:
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
git branch -M main
git push -u origin main
```

### 3. Deploy on Render

1. **Go to Render:**
   - Visit: https://render.com
   - Click "Get Started" or "Sign Up"
   - Sign up with your GitHub account

2. **Create New Web Service:**
   - Click "New +" button (top right)
   - Select "Web Service"
   - Click "Connect" next to your GitHub repository
   - If you don't see it, click "Configure account" to grant access

3. **Configure Service:**
   - **Name:** `travel-assist-ai` (or your choice)
   - **Region:** Choose closest to you
   - **Branch:** `main`
   - **Root Directory:** Leave blank
   - **Runtime:** Python 3
   - **Build Command:** `pip install -r requirements.txt`
   - **Start Command:** `gunicorn app:app`
   - **Instance Type:** Free

4. **Add Environment Variable:**
   - Scroll down to "Environment Variables"
   - Click "Add Environment Variable"
   - **Key:** `GOOGLE_API_KEY`
   - **Value:** Your Google Gemini API key (from .env file)
   - Click "Add"

5. **Deploy:**
   - Click "Create Web Service"
   - Wait 2-5 minutes for deployment
   - Render will show build logs

### 4. Access Your App

Once deployed, you'll get a URL like:
```
https://travel-assist-ai-xxxx.onrender.com
```

Click on it to access your chatbot!

---

## Important Notes

### Free Tier Limitations
- ✅ Free forever
- ⚠️ Spins down after 15 minutes of inactivity
- ⚠️ First request after spin-down takes 30-60 seconds
- ✅ 750 hours/month free

### Keeping It Active
If you want to prevent spin-down, upgrade to paid tier ($7/month) or use a service like:
- UptimeRobot (https://uptimerobot.com) - Free pings every 5 minutes

### Updating Your App

To update after making changes:
```bash
git add .
git commit -m "Update description"
git push
```

Render will automatically redeploy!

---

## Troubleshooting

### Build Failed
- Check build logs in Render dashboard
- Verify `requirements.txt` is correct
- Make sure all files are committed to GitHub

### App Not Starting
- Check if `GOOGLE_API_KEY` environment variable is set
- View logs in Render dashboard
- Ensure gunicorn is in requirements.txt

### 404 Error
- Check if templates folder is in repository
- Verify static files are uploaded

---

## Alternative: One-Click Deploy

You can also add a "Deploy to Render" button to your README:

```markdown
[![Deploy to Render](https://render.com/images/deploy-to-render-button.svg)](https://render.com/deploy)
```

---

## Next Steps

1. ✅ Deploy to Render
2. 📱 Test on mobile devices
3. 📊 Monitor usage in Render dashboard
4. 🔄 Set up auto-updates with GitHub
5. 📈 Consider upgrading if you get high traffic

Your chatbot is now live and accessible worldwide! 🎉
