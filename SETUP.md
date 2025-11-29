# Setup Guide - Student Learning Outcome App

## Quick Setup Steps

### 1. Get Your Gemini API Key

1. Visit: **https://aistudio.google.com/apikey**
   - Alternative: https://makersuite.google.com/app/apikey
2. Sign in with your Google account
3. Click **"Create API Key"** or select an existing project
4. Copy your API key (it looks like: `AIza...`)

### 2. Update Your API Key

**Option A: Using PowerShell (Quick)**
```powershell
# Replace YOUR_API_KEY_HERE with your actual key
$apiKey = "YOUR_API_KEY_HERE"
Set-Content -Path .env.local -Value "GEMINI_API_KEY=$apiKey"
```

**Option B: Manual Edit**
1. Open `.env.local` file in the project root
2. Replace `PLACEHOLDER_API_KEY` with your actual API key
3. Save the file

### 3. Restart the Development Server

After updating your API key:
1. Stop the current server (press `Ctrl+C` in the terminal)
2. Start it again:
   ```powershell
   npm run dev
   ```

### 4. Access Your App

Open your browser and go to: **http://localhost:3000**

---

## Troubleshooting

**If the API key doesn't work:**
- Make sure there are no extra spaces in the `.env.local` file
- Ensure the file format is exactly: `GEMINI_API_KEY=your_key_here`
- Restart the dev server after making changes

**If port 3000 is already in use:**
- The server is already running! Just open http://localhost:3000

---

## Need Help?

If you already have your API key ready, run the PowerShell command above or manually edit the `.env.local` file.

