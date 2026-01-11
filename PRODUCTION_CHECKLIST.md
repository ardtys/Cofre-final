# ✅ Production Checklist - Cofre App

**Status:** ⚠️ **BELUM SIAP** - Ada beberapa issue kritis yang harus diperbaiki

Last Updated: 15 Desember 2025

---

## 🔴 CRITICAL ISSUES - HARUS DIPERBAIKI

### 1. **Backend Production URL**
**Status:** ❌ BELUM DIATUR
**Lokasi:** `mobile/src/config/api.config.js`

**Masalah:**
```javascript
// Line 37 - Masih placeholder
PRODUCTION: ENV_PRODUCTION_API_URL || 'https://api.production.com/api',
```

**Solusi:**
- Deploy backend ke server production (AWS EC2, DigitalOcean, dll)
- Dapatkan domain/IP production
- Update environment variable atau langsung di code:
```javascript
PRODUCTION: 'https://api.cofre.app/api',
```

---

### 2. **EAS Project ID**
**Status:** ❌ BELUM DIATUR
**Lokasi:** `mobile/app.json` line 82-84

**Masalah:**
```json
"extra": {
  "eas": {
    "projectId": "your-project-id-here"  // ❌ Masih placeholder
  }
}
```

**Solusi:**
```bash
# Install EAS CLI
npm install -g eas-cli

# Login to Expo
eas login

# Initialize EAS Project
cd mobile
eas init

# Ini akan otomatis update app.json dengan project ID yang benar
```

---

### 3. **Sensitive Data di .env**
**Status:** ⚠️ TEREKSPOS
**Lokasi:** `backend/.env`

**Masalah:**
- AWS credentials terekspos di file (lines 62-68)
- Gemini API key terekspos (line 73)
- File .env ter-commit di git

**Solusi:**
1. **SEGERA** revoke dan regenerate semua API keys:
   - AWS Access Key & Secret
   - Gemini API Key

2. Tambahkan ke `.gitignore`:
```gitignore
.env
.env.local
.env.production
```

3. Buat `.env.example` tanpa nilai sebenarnya:
```env
AWS_ACCESS_KEY_ID=your_key_here
AWS_SECRET_ACCESS_KEY=your_secret_here
GEMINI_API_KEY=your_key_here
```

4. Update existing credentials di AWS & Google Cloud Console

---

### 4. **Backend Environment - Production Settings**
**Status:** ❌ MASIH DEVELOPMENT
**Lokasi:** `backend/.env`

**Masalah:**
```env
APP_ENV=local          # ❌ Harus: production
APP_DEBUG=true         # ❌ Harus: false (security risk!)
```

**Solusi untuk Production:**
```env
APP_NAME="Cofre API"
APP_ENV=production
APP_KEY=base64:... (keep existing)
APP_DEBUG=false                    # ✅ PENTING!
APP_URL=https://api.cofre.app      # URL production
APP_TIMEZONE=Asia/Jakarta          # Sesuaikan timezone

# Database - Ganti ke MySQL/PostgreSQL
DB_CONNECTION=mysql
DB_HOST=your_db_host
DB_PORT=3306
DB_DATABASE=cofre_production
DB_USERNAME=cofre_user
DB_PASSWORD=secure_password_here

# Email - Setup real SMTP
MAIL_MAILER=smtp
MAIL_HOST=smtp.gmail.com
MAIL_PORT=587
MAIL_USERNAME=your_email@gmail.com
MAIL_PASSWORD=your_app_password
MAIL_FROM_ADDRESS=noreply@cofre.app
MAIL_FROM_NAME="Cofre"
```

---

### 5. **Database SQLite → MySQL/PostgreSQL**
**Status:** ⚠️ GUNAKAN DB PRODUCTION
**Lokasi:** `backend/.env`

**Masalah:**
- Masih pakai SQLite (untuk development only)
- Tidak scalable untuk production

**Solusi:**
1. Setup MySQL/PostgreSQL di production server
2. Update `.env` dengan credentials DB production
3. Run migrations di production:
```bash
php artisan migrate --force
php artisan db:seed --class=AdminSeeder  # Buat admin user
```

---

### 6. **Security - NSAppTransportSecurity**
**Status:** ⚠️ TERLALU PERMISIF
**Lokasi:** `mobile/app.json` lines 31-34

**Masalah:**
```json
"NSAppTransportSecurity": {
  "NSAllowsArbitraryLoads": true,      // ❌ Terlalu permisif!
  "NSAllowsLocalNetworking": true      // ❌ Hanya untuk dev!
}
```

**Solusi untuk Production:**
```json
"NSAppTransportSecurity": {
  "NSExceptionDomains": {
    "api.cofre.app": {
      "NSExceptionAllowsInsecureHTTPLoads": false,
      "NSIncludesSubdomains": true
    }
  }
}
```

Atau lebih baik, HAPUS keseluruhan `NSAppTransportSecurity` jika backend sudah HTTPS.

---

### 7. **Android - usesCleartextTraffic**
**Status:** ⚠️ AKTIF (SECURITY RISK!)
**Lokasi:** `mobile/app.json` line 48

**Masalah:**
```json
"usesCleartextTraffic": true,  // ❌ Mengizinkan HTTP (tidak aman!)
```

**Solusi:**
```json
"usesCleartextTraffic": false,  // ✅ Wajib HTTPS untuk production
```

**PENTING:** Backend production HARUS pakai HTTPS/SSL!

---

## ⚠️ WARNINGS - Sangat Disarankan Diperbaiki

### 8. **Console.log Statements**
**Status:** ⚠️ BANYAK CONSOLE LOG

**Masalah:**
- Banyak `console.log()` di production code
- Bisa expose sensitive data
- Menurunkan performance

**Lokasi:**
- `mobile/src/services/ApiService.js`
- `mobile/src/contexts/AuthContext.js`
- `mobile/src/screens/*.js`

**Solusi:**
Buat utility function untuk production logging:

```javascript
// mobile/src/utils/logger.js
export const logger = {
  log: (...args) => {
    if (__DEV__) {
      console.log(...args);
    }
  },
  error: (...args) => {
    console.error(...args); // Always log errors
  },
  warn: (...args) => {
    if (__DEV__) {
      console.warn(...args);
    }
  },
};
```

Replace all `console.log` dengan `logger.log`.

---

### 9. **Video Auto-Approve**
**Status:** ⚠️ AKTIF (MODERATION BYPASS!)
**Lokasi:** `backend/.env` line 78

**Masalah:**
```env
VIDEO_AUTO_APPROVE=true  # ❌ Semua video auto-approved tanpa moderation!
```

**Solusi untuk Production:**
```env
VIDEO_AUTO_APPROVE=false  # ✅ Require manual moderation
```

---

### 10. **Rate Limiting - Development Mode**
**Status:** ⚠️ TERLALU LONGGAR
**Lokasi:** `backend/routes/api.php`

**Masalah:**
```php
// Line 73 - Profile update
Route::put('/user/profile', ...)->middleware('throttle:100,1'); // 100 updates per minute!

// Line 75 - Avatar upload
Route::post('/user/avatar', ...); // NO RATE LIMIT!

// Line 81 - Badge apply
Route::post('/badge/apply', ...)->middleware('throttle:60,1'); // 60 per minute!
```

**Solusi untuk Production:**
```php
// Profile
Route::put('/user/profile', ...)->middleware('throttle:10,1');

// Avatar upload
Route::post('/user/avatar', ...)->middleware('throttle:5,60'); // 5 per hour

// Badge apply
Route::post('/badge/apply', ...)->middleware('throttle:3,1440'); // 3 per day
```

---

### 11. **App Version & Build Numbers**
**Status:** ✅ OK tapi perlu tracking
**Lokasi:** `mobile/app.json`

**Current:**
```json
"version": "1.0.0",
"android": {
  "versionCode": 1
},
"ios": {
  "buildNumber": "1.0.0"
}
```

**Untuk setiap update:**
- Increment `versionCode` untuk Android (2, 3, 4...)
- Increment `version` untuk display (1.0.0 → 1.0.1 → 1.1.0)
- Update `buildNumber` untuk iOS

---

### 12. **Error Handling & User Feedback**
**Status:** ⚠️ PERLU IMPROVEMENT

**Issues:**
- Banyak error messages dalam English, app target Indonesia
- Generic error messages kurang helpful
- Tidak ada error tracking (Sentry, etc)

**Solusi:**
1. Translate all error messages ke Indonesia
2. Add error tracking:
```bash
npm install @sentry/react-native
```

3. Setup Sentry di `App.js`:
```javascript
import * as Sentry from "@sentry/react-native";

Sentry.init({
  dsn: "your-sentry-dsn",
  environment: __DEV__ ? 'development' : 'production',
});
```

---

## 📝 RECOMMENDED - Best Practices

### 13. **Backend Optimization**
**Pre-deployment optimization:**

```bash
cd backend

# Clear all caches
php artisan cache:clear
php artisan config:clear
php artisan route:clear
php artisan view:clear

# Rebuild optimized caches
php artisan config:cache
php artisan route:cache
php artisan view:cache
php artisan optimize

# Run production migrations
php artisan migrate --force
```

---

### 14. **Mobile Build Configuration**
**Create `eas.json`:**

```json
{
  "build": {
    "production": {
      "env": {
        "PRODUCTION_API_URL": "https://api.cofre.app/api"
      },
      "android": {
        "buildType": "apk",
        "gradleCommand": ":app:assembleRelease"
      },
      "ios": {
        "buildConfiguration": "Release"
      }
    },
    "development": {
      "developmentClient": true,
      "distribution": "internal"
    }
  }
}
```

---

### 15. **Privacy Policy & Terms**
**Status:** ❌ BELUM ADA

**REQUIRED untuk Play Store & App Store:**
1. Buat Privacy Policy (GDPR compliant)
2. Buat Terms of Service
3. Host di website (https://cofre.app/privacy)
4. Update `app.json`:

```json
"ios": {
  "config": {
    "usesNonExemptEncryption": false
  },
  "privacyManifests": {
    "NSPrivacyAccessedAPITypes": [...]
  }
},
"android": {
  "permissions": [...],
  "privacyPolicy": "https://cofre.app/privacy"
}
```

---

### 16. **App Store Assets**
**Status:** ⚠️ PERLU DISIAPKAN

**Google Play Store Requirements:**
- [ ] Feature Graphic (1024 x 500)
- [ ] Screenshots (min 2, max 8)
  - Phone: 320px - 3840px
  - Tablet: 1024px - 7680px
- [ ] App Icon (512 x 512)
- [ ] Short Description (80 chars)
- [ ] Full Description (4000 chars)
- [ ] Category: Social / Food & Drink
- [ ] Content Rating questionnaire
- [ ] Privacy Policy URL

**Apple App Store Requirements:**
- [ ] Screenshots untuk berbagai device sizes
  - iPhone 6.7" (1290 x 2796)
  - iPhone 6.5" (1242 x 2688)
  - iPhone 5.5" (1242 x 2208)
  - iPad Pro 12.9" (2048 x 2732)
- [ ] App Preview videos (optional)
- [ ] App Icon (1024 x 1024)
- [ ] Description (max 4000 chars)
- [ ] Keywords (max 100 chars)
- [ ] Privacy Policy URL
- [ ] Support URL

---

### 17. **Testing Checklist**
**Status:** ⚠️ PERLU TESTING MENYELURUH

**Critical Flows:**
- [ ] Register → Email Verification → Login
- [ ] Upload Video → View in Feed
- [ ] Upload Story → View → Delete
- [ ] Like, Comment, Share video
- [ ] Follow/Unfollow users
- [ ] Create Playlist → Add videos
- [ ] Search videos, users
- [ ] AI Food Scanner
- [ ] Badge Application
- [ ] Profile Edit (bio, avatar, settings)
- [ ] Push Notifications
- [ ] Logout → Login again

**Devices:**
- [ ] Android (min version 5.0 - API 21)
- [ ] iOS (min version 13.0)
- [ ] Different screen sizes
- [ ] Slow network conditions
- [ ] Offline mode

---

### 18. **Performance Optimization**
**Recommended:**

1. **Images:**
   - Optimize all assets dengan ImageOptim/TinyPNG
   - Use WebP format where possible

2. **Code Splitting:**
   - Lazy load screens yang jarang dipakai

3. **Bundle Size:**
```bash
# Check bundle size
cd mobile
npx expo export --platform android

# Analyze
npx react-native-bundle-visualizer
```

---

### 19. **Analytics & Monitoring**
**Status:** ❌ BELUM ADA

**Recommended:**
1. **Google Analytics / Firebase Analytics**
2. **Crash Reporting:** Sentry / Crashlytics
3. **Performance Monitoring:** Firebase Performance
4. **User Feedback:** In-app feedback form

---

### 20. **Backup & Recovery**
**Status:** ⚠️ PERLU SETUP

**Production checklist:**
- [ ] Database backup strategy (daily automated)
- [ ] S3 backup/versioning enabled
- [ ] Environment variables documented
- [ ] Disaster recovery plan
- [ ] Monitoring & alerts setup

---

## 🚀 DEPLOYMENT STEPS

### Backend Deployment

1. **Pilih Hosting Provider:**
   - AWS EC2 + RDS (Scalable)
   - DigitalOcean Droplet (Simple)
   - Laravel Forge (Managed, Recommended)

2. **Setup Server:**
```bash
# Update packages
sudo apt update && sudo apt upgrade

# Install PHP 8.2
sudo apt install php8.2 php8.2-cli php8.2-fpm php8.2-mysql php8.2-sqlite3

# Install Composer
curl -sS https://getcomposer.org/installer | php
sudo mv composer.phar /usr/local/bin/composer

# Install Nginx
sudo apt install nginx

# Install MySQL
sudo apt install mysql-server

# SSL Certificate (Let's Encrypt)
sudo apt install certbot python3-certbot-nginx
sudo certbot --nginx -d api.cofre.app
```

3. **Deploy Code:**
```bash
git clone <your-repo>
cd backend
composer install --optimize-autoloader --no-dev
php artisan key:generate
php artisan migrate --force
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

---

### Mobile Deployment

1. **Build Production APK:**
```bash
cd mobile

# Update version di app.json
# "version": "1.0.0" → "1.0.1" (contoh)
# "versionCode": 1 → 2

# Build dengan EAS
eas build --platform android --profile production

# Atau build locally
expo run:android --variant release
```

2. **Test APK:**
```bash
# Install APK di real device
adb install app-release.apk

# Test semua critical flows
```

3. **Submit ke Play Store:**
```bash
# Via EAS
eas submit --platform android

# Atau upload manual via Play Console
# https://play.google.com/console
```

**Play Store Submission Steps:**
1. Create app listing
2. Upload APK/AAB
3. Fill store listing (title, description, screenshots)
4. Set content rating
5. Set pricing (Free)
6. Submit for review

---

## ✅ FINAL CHECKLIST SEBELUM SUBMIT

### Critical (MUST FIX):
- [ ] Production API URL configured
- [ ] EAS Project ID setup
- [ ] Revoke & regenerate all exposed API keys
- [ ] Backend APP_DEBUG=false
- [ ] Backend APP_ENV=production
- [ ] Database MySQL/PostgreSQL setup
- [ ] Remove NSAllowsArbitraryLoads
- [ ] Set usesCleartextTraffic=false
- [ ] Backend SSL/HTTPS enabled

### High Priority:
- [ ] Replace console.log dengan logger
- [ ] VIDEO_AUTO_APPROVE=false
- [ ] Update rate limits untuk production
- [ ] Privacy Policy & Terms created
- [ ] All error messages in Indonesian
- [ ] Error tracking (Sentry) setup

### Recommended:
- [ ] App Store assets prepared
- [ ] Analytics setup
- [ ] Performance optimization
- [ ] Comprehensive testing done
- [ ] Backup strategy implemented

---

## 📊 READINESS SCORE

**Current Status:** 45/100

**Breakdown:**
- ❌ Critical Issues: 0/7 Fixed
- ⚠️ Warnings: 0/5 Fixed
- ✅ Recommended: 0/8 Done

**Estimate Time to Production Ready:** 3-5 days

**Priority Order:**
1. Fix critical security issues (Keys, Debug mode)
2. Setup production backend + database
3. Configure production API URLs
4. Remove development flags
5. Test thoroughly
6. Prepare store assets
7. Submit for review

---

## 📞 NEED HELP?

Jika ada pertanyaan atau butuh bantuan setup production:
1. Dokumentasi Laravel: https://laravel.com/docs/11.x/deployment
2. Expo Build Docs: https://docs.expo.dev/build/introduction/
3. Play Store Guide: https://support.google.com/googleplay/android-developer/

---

**Good luck with your launch! 🚀**

Last updated: 15 Desember 2025
