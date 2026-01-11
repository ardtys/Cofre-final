# 🚨 SECURITY ALERT - URGENT ACTION REQUIRED

**Date:** 15 Desember 2025
**Severity:** 🔴 **CRITICAL**

---

## ⚠️ EXPOSED CREDENTIALS DETECTED

Your `.env` file with **REAL API CREDENTIALS** has been committed to version control!

### 🔓 Exposed Secrets:

1. **AWS/Cloudflare R2 Credentials:**
   - Access Key ID: `200f99f600c475946208cd068543bcb1`
   - Secret Access Key: `275edf9aa449aa3316caf550c143345db013b079d8c7dc93dc874222aa51bb08`
   - Bucket: `covre-videos`
   - Endpoint: `754f591faf767925f72ad324617d6ac0.r2.cloudflarestorage.com`

2. **Google Gemini API Key:**
   - API Key: `AIzaSyBKvEhXW2tNdQdc5aJSDYImvagZ7RrJ01E`

---

## 🚨 IMMEDIATE ACTIONS REQUIRED

### Step 1: Revoke Compromised Credentials (DO THIS NOW!)

#### Cloudflare R2:
```
1. Login to Cloudflare Dashboard
   → https://dash.cloudflare.com/

2. Navigate to R2
   → Click "R2" in left sidebar
   → Select your account

3. Manage API Tokens
   → Click "Manage R2 API Tokens"
   → Find token: 200f99f600c475946208cd068543bcb1
   → Click "Delete" or "Revoke"

4. Create NEW API Token
   → Click "Create API Token"
   → Set permissions: "Object Read & Write"
   → Set bucket: covre-videos
   → Copy NEW credentials
```

#### Google Gemini AI:
```
1. Go to Google AI Studio
   → https://makersuite.google.com/app/apikey

2. Delete old API key
   → Find key: AIzaSyBKvEhXW2tNdQdc5aJSDYImvagZ7RrJ01E
   → Click "Delete"

3. Create NEW API key
   → Click "Create API Key"
   → Select project
   → Copy new key immediately
```

---

### Step 2: Update .env with NEW Credentials

```bash
cd backend

# Edit .env file
# Replace old credentials with NEW ones from Step 1
nano .env  # or use your preferred editor
```

Update these lines in `.env`:
```env
AWS_ACCESS_KEY_ID=your_NEW_access_key_here
AWS_SECRET_ACCESS_KEY=your_NEW_secret_key_here
GEMINI_API_KEY=your_NEW_gemini_key_here
```

---

### Step 3: Secure Git Repository

```bash
# Add .env to .gitignore
echo ".env" >> .gitignore
echo ".env.local" >> .gitignore
echo ".env.production" >> .gitignore

# Remove .env from git history (CRITICAL!)
git rm --cached backend/.env
git rm --cached mobile/.env.local

# Commit the removal
git add .gitignore
git commit -m "Security: Remove .env from version control"

# Push changes
git push origin main
```

⚠️ **IMPORTANT:** Simply deleting .env is NOT enough! It remains in git history.

---

### Step 4: Clean Git History (Optional but Recommended)

If you want to completely remove credentials from git history:

```bash
# Using BFG Repo-Cleaner (recommended)
# Download from: https://rtyley.github.io/bfg-repo-cleaner/

# Remove .env from ALL commits
java -jar bfg.jar --delete-files .env

# Clean up
git reflog expire --expire=now --all
git gc --prune=now --aggressive

# Force push (WARNING: This rewrites history!)
git push --force
```

**WARNING:** This rewrites git history. Coordinate with your team first!

---

## 🛡️ Prevention - Setup Proper Security

### 1. Environment Variables Best Practices

**Development:**
```bash
# backend/.env (NEVER commit this!)
cp backend/.env.example backend/.env
# Fill in real credentials
```

**Production:**
```bash
# Use environment variables on server
# AWS: Use IAM roles
# Heroku: heroku config:set
# Vercel: Environment Variables in dashboard
```

### 2. Update .gitignore

```gitignore
# Environment files
.env
.env.local
.env.*.local
.env.production
.env.staging

# Sensitive files
backend/.env
mobile/.env.local
google-service-account.json
*.pem
*.key
*.p12
```

### 3. Pre-commit Hook

Create `.git/hooks/pre-commit`:
```bash
#!/bin/bash
# Check for potential secrets
if git diff --cached --name-only | grep -E "\.env$|\.env\."; then
    echo "❌ ERROR: Attempting to commit .env file!"
    echo "Please remove it from staging: git reset HEAD .env"
    exit 1
fi

# Check for API keys in staged files
if git diff --cached | grep -E "AIzaSy|AKIA|sk_live|sk_test"; then
    echo "❌ WARNING: Potential API key detected!"
    echo "Please review your changes before committing."
    exit 1
fi
```

Make it executable:
```bash
chmod +x .git/hooks/pre-commit
```

---

## 📋 Security Checklist

After completing above steps, verify:

- [ ] Old API keys revoked/deleted
- [ ] New API keys generated
- [ ] `.env` updated with new keys
- [ ] `.env` added to `.gitignore`
- [ ] `.env` removed from git (`git rm --cached`)
- [ ] Changes committed and pushed
- [ ] Tested that app still works with new keys
- [ ] Pre-commit hook installed (optional)
- [ ] Team notified about key rotation

---

## 🎯 Next Steps

1. **Monitor for unauthorized usage:**
   - Check AWS/R2 billing for unusual charges
   - Check Gemini API usage dashboard

2. **Enable 2FA:**
   - Cloudflare account
   - Google account
   - GitHub account

3. **Use secret management tools:**
   - **Development:** `dotenv` (already using)
   - **Production:** AWS Secrets Manager, HashiCorp Vault, or cloud provider secrets

4. **Regular security audits:**
   - Run `git secrets` to scan for credentials
   - Use GitHub's secret scanning (enable in repo settings)

---

## 📞 Need Help?

- Cloudflare Support: https://support.cloudflare.com/
- Google Cloud Support: https://cloud.google.com/support
- Git History Cleanup Guide: https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/removing-sensitive-data-from-a-repository

---

**Remember:** Security is not a one-time task. Stay vigilant! 🛡️
