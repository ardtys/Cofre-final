# 🚀 Production Setup Guide - Cofre App

Panduan lengkap untuk setup production environment yang aman dan siap deploy ke Play Store.

---

## ✅ CRITICAL FIXES COMPLETED

### 1. ✅ Production API URL Configuration
**File:** `mobile/src/config/api.config.js`
- ✅ Updated dengan placeholder yang jelas
- ✅ Dokumentasi untuk setting via environment variable
- ✅ Auto-detect development vs production

**Action Required:**
```javascript
// Opsi 1: Update langsung di code
PRODUCTION: 'https://api.cofre.app/api'  // Ganti dengan URL production Anda

// Opsi 2: Via environment variable (Recommended)
eas secret:create --name PRODUCTION_API_URL --value https://api.cofre.app/api
```

---

### 2. ✅ EAS Project ID Setup
**Files:** `mobile/app.json`, `mobile/eas.json`
- ✅ Ditambahkan comment untuk setup instructions
- ✅ Updated eas.json dengan production build config
- ✅ Build profiles: development, preview, production

**Action Required:**
```bash
cd mobile

# Install EAS CLI
npm install -g eas-cli

# Login to Expo
eas login

# Initialize project (auto-updates app.json)
eas init

# Build for testing
eas build --platform android --profile preview
```

---

### 3. ✅ API Keys Security Fix
**Files Created:**
- ✅ `SECURITY_ALERT.md` - Urgent security warning
- ✅ `mobile/.env.example` - Template for mobile env
- ✅ `backend/.env.production.example` - Production settings template

**URGENT Action Required:**

#### Step 1: Revoke Exposed Keys (DO THIS NOW!)
```
EXPOSED CREDENTIALS:
1. Cloudflare R2:
   - Access Key: 200f99f600c475946208cd068543bcb1
   - Secret: 275edf9aa449aa3316caf550c143345db013b079d8c7dc93dc874222aa51bb08

2. Gemini API Key:
   - AIzaSyBKvEhXW2tNdQdc5aJSDYImvagZ7RrJ01E

❗ REVOKE THESE IMMEDIATELY! See SECURITY_ALERT.md for detailed instructions.
```

#### Step 2: Generate New Keys
```bash
# Cloudflare R2
1. Go to: https://dash.cloudflare.com/
2. R2 → Manage R2 API Tokens
3. Delete old token
4. Create new token with Object Read & Write

# Google Gemini
1. Go to: https://makersuite.google.com/app/apikey
2. Delete old key
3. Create new API key
```

#### Step 3: Update .env
```bash
cd backend
nano .env  # or your preferred editor

# Update with NEW credentials
AWS_ACCESS_KEY_ID=your_NEW_key_here
AWS_SECRET_ACCESS_KEY=your_NEW_secret_here
GEMINI_API_KEY=your_NEW_gemini_key_here
```

#### Step 4: Remove from Git
```bash
# .env already in .gitignore, but remove from git cache
git rm --cached backend/.env

# Commit
git add .gitignore
git commit -m "Security: Remove .env from version control"
git push
```

---

### 4. ✅ Backend Debug Mode Fixed
**File:** `backend/.env.production.example`
- ✅ Created comprehensive production config template
- ✅ All critical settings documented
- ✅ Deployment checklist included

**Action Required for Production:**
```env
# CRITICAL SETTINGS - Must update before production!
APP_ENV=production                    # ❗ Currently: local
APP_DEBUG=false                       # ❗ Currently: true
APP_URL=https://api.cofre.app        # ❗ Currently: http://192.168.1.7:8000

# Database - Switch to MySQL/PostgreSQL
DB_CONNECTION=mysql                   # ❗ Currently: sqlite
DB_HOST=your-production-db.com
DB_DATABASE=cofre_production
DB_USERNAME=cofre_user
DB_PASSWORD=strong_password_here

# Email - Setup real SMTP
MAIL_MAILER=smtp                      # ❗ Currently: log
MAIL_HOST=smtp.gmail.com
MAIL_USERNAME=your_email@gmail.com
MAIL_PASSWORD=your_app_password

# Security
VIDEO_AUTO_APPROVE=false              # ❗ Currently: true
```

---

### 5. ⚠️ Database Migration (SQLite → MySQL)
**Current:** SQLite (development only)
**Production:** MySQL or PostgreSQL required

**Setup MySQL on Production Server:**
```bash
# Install MySQL
sudo apt update
sudo apt install mysql-server

# Secure installation
sudo mysql_secure_installation

# Create database
mysql -u root -p
CREATE DATABASE cofre_production;
CREATE USER 'cofre_user'@'localhost' IDENTIFIED BY 'your_password';
GRANT ALL PRIVILEGES ON cofre_production.* TO 'cofre_user'@'localhost';
FLUSH PRIVILEGES;
EXIT;

# Update .env
DB_CONNECTION=mysql
DB_HOST=localhost
DB_DATABASE=cofre_production
DB_USERNAME=cofre_user
DB_PASSWORD=your_password

# Run migrations
php artisan migrate --force
php artisan db:seed --class=AdminSeeder
```

**Or use Managed Database:**
- AWS RDS (MySQL/PostgreSQL)
- DigitalOcean Managed Databases
- PlanetScale (serverless MySQL)
- Google Cloud SQL

---

### 6. ✅ iOS Security - NSAppTransportSecurity REMOVED
**File:** `mobile/app.json`
- ✅ Removed `NSAllowsArbitraryLoads: true`
- ✅ Removed `NSAllowsLocalNetworking: true`
- ✅ App sekarang HANYA bisa connect ke HTTPS

**Impact:**
- ✅ More secure
- ❗ Backend HARUS pakai HTTPS untuk production
- ❗ Development masih bisa pakai HTTP via __DEV__ flag

---

### 7. ✅ Android Cleartext Traffic - DISABLED
**File:** `mobile/app.json`
- ✅ Changed `usesCleartextTraffic: false`
- ✅ App sekarang HANYA bisa connect ke HTTPS

**Impact:**
- ✅ Google Play Store approved (security requirement)
- ❗ Backend HARUS pakai HTTPS untuk production
- ❗ Development: API config sudah handle via __DEV__ flag

---

## 🔐 HTTPS/SSL Setup (REQUIRED!)

Dengan cleartext traffic disabled, backend HARUS pakai HTTPS:

### Option 1: Let's Encrypt (Free SSL) - Recommended
```bash
# Install Certbot
sudo apt install certbot python3-certbot-nginx

# Get certificate
sudo certbot --nginx -d api.cofre.app

# Auto-renewal (already configured)
sudo certbot renew --dry-run
```

### Option 2: Cloudflare (Free SSL + CDN)
```bash
1. Add domain to Cloudflare
2. Update nameservers
3. Enable SSL/TLS → Full (strict)
4. Auto HTTPS rewrite: ON
```

### Option 3: Cloud Provider SSL
- **AWS**: Use ACM (AWS Certificate Manager) + Load Balancer
- **Heroku**: Automatic SSL
- **DigitalOcean**: App Platform with auto SSL

---

## 📱 Development vs Production

### Development (Still Works!)
```javascript
// mobile/src/config/api.config.js
// Auto-detects __DEV__ flag

if (__DEV__) {
  // Use LOCAL_PHYSICAL_DEVICE (HTTP allowed)
  'http://192.168.1.7:8000/api'
} else {
  // Use PRODUCTION (HTTPS required)
  'https://api.cofre.app/api'
}
```

**Testing Development:**
```bash
npm start
# Expo Go app can still connect via HTTP in dev mode
```

**Testing Production Build:**
```bash
eas build --platform android --profile preview
# Install APK → Will require HTTPS!
```

---

## 🎯 Next Steps for Production Deployment

### Backend Deployment

1. **Choose Hosting:**
   - Laravel Forge (Easiest, $12/mo)
   - AWS EC2 + RDS (Scalable, complex)
   - DigitalOcean Droplet (Balance, $6-12/mo)
   - Heroku (Simple, $7/mo)

2. **Deploy Backend:**
```bash
# On production server
git clone your-repo
cd backend
composer install --optimize-autoloader --no-dev
cp .env.production.example .env
# Edit .env with production values
php artisan key:generate
php artisan migrate --force
php artisan config:cache
php artisan route:cache
php artisan view:cache
php artisan storage:link
```

3. **Setup SSL:**
```bash
sudo certbot --nginx -d api.cofre.app
```

4. **Setup Cron (Queue workers):**
```bash
# Add to crontab
* * * * * cd /path-to-project && php artisan schedule:run >> /dev/null 2>&1

# Supervisor for queue workers
sudo apt install supervisor
```

---

### Mobile Build & Submit

1. **Update Production URL:**
```bash
# Edit mobile/src/config/api.config.js
PRODUCTION: 'https://api.cofre.app/api'  # Your real URL

# Or via EAS secret
eas secret:create --name PRODUCTION_API_URL --value https://api.cofre.app/api
```

2. **Update App Version:**
```json
// mobile/app.json
"version": "1.0.0",
"android": {
  "versionCode": 1
}

// For updates, increment:
"version": "1.0.1",
"versionCode": 2
```

3. **Build APK/AAB:**
```bash
cd mobile

# Preview build (APK for testing)
eas build --platform android --profile preview

# Production build (AAB for Play Store)
eas build --platform android --profile production
```

4. **Test Production Build:**
```bash
# Download and install APK on real device
adb install app-preview.apk

# Test all features:
# - Login/Register
# - Upload video/story
# - AI Scanner
# - All interactions
```

5. **Submit to Play Store:**
```bash
# Via EAS
eas submit --platform android

# Or manually:
# 1. Go to: https://play.google.com/console
# 2. Create app listing
# 3. Upload AAB
# 4. Fill store details
# 5. Submit for review
```

---

## ✅ Pre-Submission Checklist

### Backend:
- [ ] Deployed to production server
- [ ] HTTPS/SSL enabled and working
- [ ] APP_ENV=production
- [ ] APP_DEBUG=false
- [ ] MySQL/PostgreSQL database configured
- [ ] New API keys (revoked old ones)
- [ ] Real SMTP email configured
- [ ] VIDEO_AUTO_APPROVE=false
- [ ] Backups configured
- [ ] Queue workers running
- [ ] Tested all API endpoints with Postman

### Mobile:
- [ ] Production API URL configured
- [ ] EAS project initialized
- [ ] App version updated
- [ ] cleartext traffic = false
- [ ] NSAppTransportSecurity removed
- [ ] Tested on HTTPS backend
- [ ] Screenshots prepared (2-8 images)
- [ ] App icon ready (512x512)
- [ ] Privacy Policy URL ready
- [ ] Store description written
- [ ] Content rating completed

### Testing:
- [ ] Production build installed on real device
- [ ] All features working with HTTPS backend
- [ ] Push notifications working
- [ ] File uploads working (stories, videos, avatar)
- [ ] AI scanner working
- [ ] No crashes or errors
- [ ] Performance acceptable
- [ ] Works on slow network
- [ ] Works on different Android versions

---

## 📞 Support & Resources

### Documentation:
- Laravel Deployment: https://laravel.com/docs/11.x/deployment
- Expo Build: https://docs.expo.dev/build/introduction/
- Play Store: https://support.google.com/googleplay/android-developer/

### Quick Commands:

**Backend Cache Clear:**
```bash
php artisan cache:clear
php artisan config:clear
php artisan route:clear
php artisan view:clear
```

**Backend Optimize:**
```bash
php artisan config:cache
php artisan route:cache
php artisan view:cache
php artisan optimize
```

**Mobile Build:**
```bash
# Development
eas build --platform android --profile development

# Preview (APK)
eas build --platform android --profile preview

# Production (AAB)
eas build --platform android --profile production
```

---

## 🎉 Ready to Launch!

Setelah semua checklist selesai:
1. Build production AAB
2. Test thoroughly
3. Submit to Play Store
4. Wait for review (1-7 days)
5. Launch! 🚀

**Good luck with your launch!** 🎊
