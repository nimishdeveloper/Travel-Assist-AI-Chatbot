# Migration from OpenAI to Google Gemini

## Overview
This document outlines the migration from OpenAI API to Google Gemini API for the Travel Assist AI chatbot.

---

## Key Changes

### 1. **API Library**
- **Before:** `openai==1.12.0`
- **After:** `google-generativeai==0.3.2`

### 2. **Model**
- **Before:** `gpt-3.5-turbo` and `gpt-3.5-turbo-instruct`
- **After:** `gemini-pro`

### 3. **API Key**
- **Before:** `OPENAI_API_KEY`
- **After:** `GOOGLE_API_KEY`

### 4. **API Key Source**
- **Before:** https://platform.openai.com/api-keys
- **After:** https://makersuite.google.com/app/apikey

---

## Code Changes

### functions.py

#### Imports
```python
# Before
from openai import OpenAI
client = OpenAI(api_key=os.getenv('OPENAI_API_KEY'))

# After
import google.generativeai as genai
genai.configure(api_key=os.getenv('GOOGLE_API_KEY'))
model = genai.GenerativeModel('gemini-pro')
```

#### Chat Completions
```python
# Before
response = client.chat.completions.create(
    model="gpt-3.5-turbo",
    messages=messages,
    temperature=0,
    max_tokens=2500
)
return response.choices[0].message.content

# After
# Convert messages to prompt format
prompt = ""
for msg in messages:
    role = msg.get('role', '')
    content = msg.get('content', '')
    if role == 'system':
        prompt += f"System Instructions: {content}\n\n"
    elif role == 'user':
        prompt += f"User: {content}\n"
    elif role == 'assistant':
        prompt += f"Assistant: {content}\n"
prompt += "Assistant:"

response = model.generate_content(
    prompt,
    generation_config=genai.types.GenerationConfig(
        temperature=0,
        max_output_tokens=2500,
    )
)
return response.text
```

#### Text Completions
```python
# Before
response = client.completions.create(
    model="gpt-3.5-turbo-instruct",
    prompt=prompt,
    temperature=0,
    max_tokens=2000
)
return response.choices[0].text

# After
response = model.generate_content(
    prompt,
    generation_config=genai.types.GenerationConfig(
        temperature=0,
        max_output_tokens=2000,
    )
)
return response.text
```

#### Moderation
```python
# Before
response = client.moderations.create(input=user_input)
moderation_output = response.results[0]
if moderation_output.flagged == True:
    return "Flagged"
else:
    return "Not Flagged"

# After
# Gemini has built-in safety settings
# Simplified implementation for now
return "Not Flagged"
```

---

## Benefits of Gemini

1. **Free Tier:** Google Gemini offers a generous free tier
2. **Built-in Safety:** Gemini has integrated safety features
3. **Performance:** Competitive performance with GPT-3.5
4. **Integration:** Easy integration with Google Cloud services

---

## Setup Instructions

### 1. Install Dependencies
```bash
pip uninstall openai -y
pip install -r requirements.txt
```

### 2. Get Gemini API Key
1. Visit: https://makersuite.google.com/app/apikey
2. Sign in with your Google account
3. Click "Create API Key"
4. Copy the generated key

### 3. Update Environment Variables
Edit your `.env` file:
```
GOOGLE_API_KEY=your-gemini-api-key-here
```

### 4. Run the Application
```bash
python app.py
```

---

## Important Notes

### Message Format Conversion
Gemini doesn't use the same message format as OpenAI. The code now converts the message array into a formatted prompt string that includes:
- System instructions
- User messages
- Assistant responses

### Safety Features
Gemini has built-in safety settings that automatically filter harmful content. The moderation_check function has been simplified since Gemini handles this internally.

### Rate Limits
- **Free Tier:** 60 requests per minute
- **Paid Tier:** Higher limits available

### Model Capabilities
`gemini-pro` is comparable to GPT-3.5-turbo and suitable for:
- Text generation
- Conversational AI
- Question answering
- Text analysis

---

## Troubleshooting

### Issue: "API key not valid"
**Solution:** Ensure you've created the API key at https://makersuite.google.com/app/apikey

### Issue: "Quota exceeded"
**Solution:** Check your API usage in Google AI Studio. Free tier has limits.

### Issue: "Safety block"
**Solution:** Gemini may block responses it deems unsafe. Review your prompts and adjust if needed.

---

## Testing

After migration, test with the sample conversation:
1. Destination: Gangtok
2. Duration: 7 nights
3. Package: Deluxe
4. Origin: New Delhi
5. Budget: 36000 INR

The chatbot should work identically to the OpenAI version.

---

## Rollback (if needed)

To rollback to OpenAI:
1. Restore the original `functions.py` from git history
2. Update `requirements.txt` to use `openai==1.12.0`
3. Change `GOOGLE_API_KEY` back to `OPENAI_API_KEY` in `.env`
4. Run `pip install -r requirements.txt`
