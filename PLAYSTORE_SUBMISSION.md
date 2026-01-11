# 📱 Google Play Store Submission Guide - Cofre

Panduan lengkap untuk submit aplikasi Cofre ke Google Play Store.

---

## ✅ Checklist Persiapan

### 1. 🔐 App Signing Certificate (WAJIB!)

Google Play memerlukan app signing certificate untuk verifikasi aplikasi Anda.

#### Generate Upload Keystore:

```bash
cd mobile

# Generate keystore
keytool -genkeypair -v -storetype PKCS12 \
  -keystore cofre-upload-key.keystore \
  -alias cofre-key-alias \
  -keyalg RSA \
  -keysize 2048 \
  -validity 10000

# Anda akan diminta:
# - Password untuk keystore (SIMPAN INI!)
# - Nama, Organisasi, Kota, dll.
```

**⚠️ PENTING**:
- Simpan file `.keystore` dan passwordnya dengan AMAN
- Jangan commit ke git!
- Backup di tempat aman (cloud storage pribadi)
- Jika hilang, Anda tidak bisa update app!

#### Configure EAS Build:

```bash
# Create credentials.json
cat > credentials.json << EOF
{
  "android": {
    "keystore": {
      "keystorePath": "./cofre-upload-key.keystore",
      "keystorePassword": "your_keystore_password",
      "keyAlias": "cofre-key-alias",
      "keyPassword": "your_key_password"
    }
  }
}
EOF

# Add to .gitignore
echo "credentials.json" >> .gitignore
echo "*.keystore" >> .gitignore
```

---

### 2. 📄 Privacy Policy (WAJIB!)

Google Play **WAJIB** meminta URL Privacy Policy jika app Anda:
- Mengumpulkan data pribadi
- Memiliki fitur login/register
- Upload konten user-generated

#### Buat Privacy Policy:

**Opsi 1: Generator Online (Gratis)**
- https://www.privacypolicygenerator.info/
- https://app-privacy-policy-generator.firebaseapp.com/
- https://www.freeprivacypolicy.com/

**Opsi 2: Template Manual**

Saya akan buatkan template Privacy Policy untuk Cofre:

```markdown
# Privacy Policy - Cofre

**Effective Date**: [Tanggal]

## 1. Information We Collect

### Personal Information:
- Name, email address
- Profile photo
- Videos and content you upload
- Comments and interactions

### Automatically Collected:
- Device information
- IP address
- App usage statistics
- Crash reports

## 2. How We Use Your Information

- To provide and improve our services
- To personalize your experience
- To communicate with you
- To ensure security and prevent fraud

## 3. Data Storage

- Videos stored on AWS S3
- User data stored on secure servers
- We do not sell your data to third parties

## 4. Your Rights

- Access your data
- Delete your account
- Opt-out of communications

## 5. Contact Us

Email: support@cofre.app
```

**Hosting Privacy Policy:**
- Upload ke website Anda (https://cofre.app/privacy)
- Atau gunakan GitHub Pages (gratis)
- Atau Google Sites (gratis)

---

### 3. 🎨 Store Listing Assets (WAJIB!)

Google Play memerlukan berbagai aset grafis:

#### A. App Icon
- **Size**: 512 x 512 px
- **Format**: PNG (32-bit)
- **Transparansi**: Boleh (tapi akan di-crop jadi circle di Play Store)

```
File: mobile/assets/playstore-icon.png
Sudah ada di: mobile/assets/icon.png (pastikan 512x512)
```

#### B. Feature Graphic
- **Size**: 1024 x 500 px
- **Format**: PNG or JPG
- **Konten**: Banner menarik dengan logo/tagline Cofre

**Buat dengan:**
- Canva: https://www.canva.com/ (gratis)
- Figma: https://www.figma.com/ (gratis)
- Template: "Google Play Feature Graphic"

**Contoh Teks:**
```
"Cofre"
Discover & Share Amazing Culinary Recipes
```

#### C. Screenshots (Minimum 2, Maksimum 8)
- **Size**: Minimal 320 px, maksimal 3840 px
- **Aspect Ratio**: 16:9 atau 9:16
- **Format**: PNG or JPG

**Recommended: Ambil 4-6 screenshots dari fitur utama:**
1. **Home Feed** - Video feed dengan resep
2. **Upload Video** - Screen upload dengan AI scanner
3. **Profile Screen** - Profile dengan videos & playlists
4. **Story Feature** - Stories dari creators
5. **Search & Discovery** - Trending & search
6. **AI Calorie Scanner** - Hasil scan kalori

**Tips:**
```bash
# Ambil screenshots dari emulator Android Studio
# Atau gunakan real device dengan USB debugging

# Cara ambil screenshot Android:
adb exec-out screencap -p > screenshot-1.png

# Atau manual: Power + Volume Down di device
```

#### D. Video (Opsional, tapi RECOMMENDED)
- **Duration**: 30 detik - 2 menit
- **Format**: MP4 or MOV
- **Max Size**: 100 MB

**Recommended: Screen recording fitur utama**
```bash
# Record screen Android
adb shell screenrecord /sdcard/demo.mp4

# Download dari device
adb pull /sdcard/demo.mp4
```

---

### 4. 📝 Store Listing Text

#### A. Short Description (80 karakter max)
```
Discover & share amazing culinary recipes through short videos
```

#### B. Full Description (4000 karakter max)

```markdown
Cofre - Discover Culinary Recipes

Cofre adalah platform berbagi resep kuliner melalui video pendek. Temukan ribuan resep lezat, tutorial memasak, dan tips kuliner dari chef dan food creators berbakat di Indonesia!

✨ FITUR UTAMA:

🎥 Short Videos
• Tonton video resep pendek bergaya TikTok
• Scroll mudah dengan autoplay
• Like, comment, dan share video favorit

👨‍🍳 Creator Tools
• Upload video resep dengan mudah
• Tag bahan dan instruksi memasak
• Tambahkan harga estimasi menu
• Stories 24 jam untuk tips cepat

🤖 AI-Powered Features
• Calorie Scanner: Scan makanan, dapatkan estimasi kalori
• Smart Recommendations berdasarkan preferensi
• AI-powered nutrition analysis

📚 Organize & Save
• Bookmark video favorit
• Buat playlist resep
• Follow chef dan creator favorit
• Trending recipes harian

🔍 Discovery
• Search resep, bahan, atau creator
• Filter by kategori (dessert, main course, dll)
• Trending & popular videos
• Tag system untuk mudah cari resep

🛡️ Safe Community
• Content moderation
• Report inappropriate content
• Block users
• Privacy controls

Bergabunglah dengan ribuan food lovers dan creators di Cofre. Download sekarang dan mulai eksplorasi dunia kuliner!

---
📧 Contact: support@cofre.app
🌐 Website: https://cofre.app
📱 Instagram: @cofre.app
```

#### C. App Category
**Pilih kategori utama:**
- **Food & Drink** (RECOMMENDED)

**Alternative:**
- Social
- Video Players & Editors

---

### 5. 🔞 Content Rating

Google Play **WAJIB** meminta content rating via questionnaire.

**Untuk Cofre:**

```
App Type: Social media or user-generated content
Contains user-generated content: YES
Moderation: YES (you have content moderation)

Age Rating: Teen (13+)
Reasons:
- User-generated content
- Social interaction features
```

**Questionnaire akan tanya:**
- Violence: NO
- Sexual content: NO (kecuali ada content creator yang upload)
- Profanity: NO (depends on moderation)
- User interaction: YES
- Shares location: NO
- Digital purchases: NO (jika belum ada in-app purchase)

**Expected Rating: PEGI 3 / ESRB Everyone / Age 3+**
*(Jika content moderation kuat)*

---

### 6. 🌍 Target Audience & Availability

#### Target Audience:
- **Age**: 13+ atau 18+ (depends on content policy Anda)
- **Countries**: Indonesia (atau worldwide)
- **Languages**: Indonesian (Bahasa Indonesia) + English

#### Country Availability:
**Recommended untuk awal:**
- 🇮🇩 Indonesia (primary market)

**Bisa expand nanti:**
- 🇲🇾 Malaysia
- 🇸🇬 Singapore
- 🇵🇭 Philippines
- 🌏 Rest of world

---

### 7. 📊 Data Safety Form (WAJIB!)

Google Play meminta Anda declare data apa yang dikumpulkan.

**Untuk Cofre, declare:**

#### Personal Information Collected:
- ✅ Name
- ✅ Email address
- ✅ User photos (profile picture)
- ✅ User videos (uploaded content)
- ✅ User comments
- ⚠️ Device ID (for analytics)

#### How data is used:
- App functionality
- Personalization
- Analytics
- Communication

#### Data sharing:
- ⚠️ Data is encrypted in transit (HTTPS)
- ⚠️ Users can request data deletion
- ⚠️ Data is not sold to third parties

#### Data deletion:
```
Users can delete their account and data via:
Settings > Account > Delete Account

Or contact: support@cofre.app
```

---

### 8. 📧 Contact Information

Google Play akan meminta:

```
Email: support@cofre.app  (WAJIB - buat email ini!)
Phone: +62 xxx-xxxx-xxxx  (Opsional)
Website: https://cofre.app  (Opsional)

Developer Name: [Nama Anda atau Perusahaan]
Developer Address: [Alamat lengkap - WAJIB untuk paid apps atau IAP]
```

**⚠️ PENTING**: Email support HARUS valid dan Anda cek regularly!

---

### 9. 🧪 Internal Testing (RECOMMENDED)

Sebelum production, test dulu dengan internal testers.

```bash
# Build AAB untuk internal testing
eas build --platform android --profile production

# Upload AAB ke Play Console
# Dashboard > Testing > Internal testing
# Upload AAB
# Add testers (maksimal 100 email)
```

**Testing Period: 1-2 minggu**
- Test semua fitur
- Check crashes via Play Console
- Collect feedback
- Fix bugs

---

## 🚀 Step-by-Step Submission Process

### Step 1: Persiapkan Backend Production

```bash
# Pastikan backend sudah HTTPS
✅ https://api.cofre.app

# Pastikan .env production sudah benar
✅ APP_DEBUG=false
✅ APP_ENV=production
✅ MySQL/PostgreSQL configured
```

### Step 2: Update App Configuration

Edit `mobile/app.json`:
```json
{
  "expo": {
    "name": "Cofre - Discover Culinary Recipes",
    "version": "1.0.0",
    "android": {
      "versionCode": 1,
      "package": "com.cofre.app"
    }
  }
}
```

### Step 3: Build Production AAB

```bash
cd mobile

# Update production API URL
# Edit: src/config/api.config.js
PRODUCTION: 'https://api.cofre.app/api'

# Build AAB
eas build --platform android --profile production

# Wait 15-30 minutes...
# Download AAB when ready
```

### Step 4: Create Google Play Console Account

```
1. Go to: https://play.google.com/console
2. Sign up ($25 one-time fee)
3. Complete developer profile
4. Accept terms & agreements
```

### Step 5: Create App Listing

```
1. Click "Create app"
2. Fill in:
   - App name: Cofre
   - Default language: Indonesian
   - App or game: App
   - Free or paid: Free
   - Declarations: Check all required boxes

3. Click "Create app"
```

### Step 6: Complete All Sections

**Dashboard will show checklist:**

```
✅ App access (if app requires login)
   - Provide demo account credentials

✅ Ads (does app contain ads?)
   - Select NO (unless you have ads)

✅ Content rating
   - Complete questionnaire

✅ Target audience
   - Select age groups: 13+

✅ News apps (is this a news app?)
   - Select NO

✅ COVID-19 contact tracing
   - Select NO

✅ Data safety
   - Complete data collection form

✅ Government apps
   - Select NO

✅ Financial features
   - Select NO

✅ Store listing
   - App name
   - Short description
   - Full description
   - App icon (512x512)
   - Feature graphic (1024x500)
   - Screenshots (min 2)
   - App category
   - Contact email
   - Privacy policy URL

✅ Main store listing
   - Complete all fields

✅ Setup > App signing
   - Use Play App Signing (Google recommended)
   - Upload keystore or let Google manage

✅ Production
   - Countries/regions: Indonesia
   - Create new release
   - Upload AAB
   - Release name: "1.0.0 - Initial Release"
   - Release notes:

     """
     🎉 Welcome to Cofre!

     Features:
     • Discover culinary recipes through short videos
     • Upload and share your own recipes
     • AI-powered calorie scanner
     • Follow your favorite food creators
     • Create playlists and save favorites

     Enjoy exploring delicious recipes!
     """
```

### Step 7: Submit for Review

```
1. Review all information
2. Click "Send for review"
3. Wait for approval (typically 1-7 days)
4. Monitor via email & Play Console dashboard
```

---

## 📋 Pre-Submission Checklist

Sebelum submit, pastikan semua ini sudah ✅:

### Technical:
- [ ] Backend deployed & running (HTTPS)
- [ ] Production API URL updated in app
- [ ] App signed with upload keystore
- [ ] AAB file generated & tested
- [ ] No crashes or critical bugs
- [ ] All features working on real device
- [ ] Tested on multiple Android versions (min: Android 6.0)
- [ ] App size reasonable (<100 MB for AAB)
- [ ] Permissions declared in manifest

### Store Listing:
- [ ] App icon (512x512 PNG)
- [ ] Feature graphic (1024x500 PNG/JPG)
- [ ] Screenshots (minimum 2, recommended 4-6)
- [ ] Short description (max 80 chars)
- [ ] Full description (detailed & engaging)
- [ ] Privacy Policy URL (live & accessible)
- [ ] Content rating completed
- [ ] Data safety form completed
- [ ] Contact email created (support@cofre.app)
- [ ] App category selected (Food & Drink)

### Compliance:
- [ ] No copyright violations
- [ ] No trademark violations
- [ ] Content moderation system active
- [ ] User reporting system working
- [ ] Terms of Service available
- [ ] Privacy Policy accessible
- [ ] GDPR/data protection compliant (if targeting EU)

### Optional (Recommended):
- [ ] Internal testing completed (1-2 weeks)
- [ ] Beta testers gave feedback
- [ ] Promo video created
- [ ] Social media accounts ready (@cofre.app)
- [ ] Website ready (https://cofre.app)
- [ ] Support email monitoring setup

---

## ⚠️ Common Rejection Reasons

**Hindari ini agar tidak ditolak:**

### 1. Missing Privacy Policy
```
❌ "App collects personal data but no privacy policy URL"
✅ Fix: Add valid privacy policy URL
```

### 2. Broken Functionality
```
❌ "App crashes on startup / key features don't work"
✅ Fix: Test thoroughly on real devices
```

### 3. Misleading Screenshots
```
❌ "Screenshots show features not in the app"
✅ Fix: Use real screenshots from actual app
```

### 4. Copyright Violations
```
❌ "Using copyrighted images/content without permission"
✅ Fix: Only use original or licensed content
```

### 5. Inappropriate Content
```
❌ "User-generated content contains inappropriate material"
✅ Fix: Implement content moderation & reporting
```

### 6. Incorrect Data Safety
```
❌ "App collects data not declared in Data Safety form"
✅ Fix: Declare all data collection accurately
```

---

## 🎯 After Submission

### Review Period (1-7 days)
- Check email daily
- Monitor Play Console dashboard
- Respond quickly to any requests

### If Approved ✅
```
1. App goes live on Play Store!
2. Share link: https://play.google.com/store/apps/details?id=com.cofre.app
3. Monitor:
   - Crash reports
   - User reviews
   - ANRs (App Not Responding)
   - Install stats
```

### If Rejected ❌
```
1. Read rejection reason carefully
2. Fix the issues
3. Upload new AAB (increment versionCode)
4. Resubmit for review
```

---

## 📈 Post-Launch Tasks

### Week 1:
- [ ] Monitor crashes (Play Console > Quality > Crashes)
- [ ] Respond to user reviews
- [ ] Check server load & performance
- [ ] Fix critical bugs immediately

### Week 2-4:
- [ ] Collect user feedback
- [ ] Plan updates/improvements
- [ ] Marketing & promotion
- [ ] ASO (App Store Optimization)

### Monthly:
- [ ] Release updates regularly (bug fixes + features)
- [ ] Monitor analytics (DAU, MAU, retention)
- [ ] Optimize based on user behavior
- [ ] Engage with community

---

## 🛠️ Useful Tools & Resources

### Design Assets:
- **Canva**: https://www.canva.com/ (Free templates)
- **Figma**: https://www.figma.com/ (Design tool)
- **Remove.bg**: https://remove.bg/ (Remove background)

### Privacy Policy:
- **Privacy Policy Generator**: https://www.privacypolicygenerator.info/
- **Firebase PP Generator**: https://app-privacy-policy-generator.firebaseapp.com/

### Testing:
- **BrowserStack**: https://www.browserstack.com/ (Device testing)
- **Firebase Test Lab**: https://firebase.google.com/docs/test-lab (Free testing)

### Analytics:
- **Google Analytics**: https://analytics.google.com/
- **Firebase Analytics**: https://firebase.google.com/docs/analytics
- **Mixpanel**: https://mixpanel.com/

### Crash Reporting:
- **Firebase Crashlytics**: https://firebase.google.com/docs/crashlytics
- **Sentry**: https://sentry.io/

---

## 📞 Support

**Google Play Support:**
- Help Center: https://support.google.com/googleplay/android-developer
- Community: https://support.google.com/googleplay/android-developer/community

**Expo Support:**
- Docs: https://docs.expo.dev/
- Forums: https://forums.expo.dev/

---

## 🎉 Ready to Launch!

Ikuti semua langkah di atas, dan Cofre siap diluncurkan ke Google Play Store!

**Good luck! 🚀**

---

Made with ❤️ for Cofre Team
