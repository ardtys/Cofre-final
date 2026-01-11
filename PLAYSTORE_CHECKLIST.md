# ✅ Play Store Submission - Quick Checklist

Checklist cepat untuk persiapan upload ke Google Play Store.

---

## 🔴 WAJIB (Tanpa ini tidak bisa submit!)

### 1. Google Play Console Account
- [ ] Daftar di https://play.google.com/console
- [ ] Bayar $25 (one-time fee)
- [ ] Verifikasi email & identitas

### 2. App Signing Certificate
- [ ] Generate upload keystore
- [ ] Simpan keystore & password dengan AMAN
- [ ] Backup ke tempat aman (Jangan commit ke git!)

### 3. Privacy Policy URL
- [ ] Buat Privacy Policy (gunakan generator atau template)
- [ ] Upload ke website/hosting (GitHub Pages/Google Sites gratis)
- [ ] Pastikan URL accessible (https://...)
- [ ] Contoh: https://cofre.app/privacy atau https://yourname.github.io/cofre-privacy

### 4. App Icon (512x512 PNG)
- [ ] Icon 512x512 pixel
- [ ] Format PNG 32-bit
- [ ] File di: mobile/assets/icon.png (check size!)

### 5. Feature Graphic (1024x500)
- [ ] Buat banner 1024x500 pixel
- [ ] PNG atau JPG
- [ ] Design di Canva/Figma (gratis)

### 6. Screenshots (Minimum 2!)
- [ ] Minimum 2 screenshots, recommended 4-6
- [ ] Ambil dari emulator/real device
- [ ] Fitur utama: Home Feed, Upload, Profile, Stories

### 7. Store Listing Text
- [ ] Short description (max 80 karakter)
- [ ] Full description (engaging, 500-4000 karakter)
- [ ] Highlight fitur utama app

### 8. Content Rating
- [ ] Complete questionnaire di Play Console
- [ ] Expected: Teen (13+) karena user-generated content

### 9. Data Safety Form
- [ ] Declare data yang dikumpulkan:
  - Name, Email, Photos, Videos
- [ ] Data encryption: YES
- [ ] User can delete data: YES

### 10. Contact Email
- [ ] Buat email support: support@cofre.app
- [ ] Atau gunakan email pribadi yang valid
- [ ] WAJIB bisa diakses & dicek regularly!

### 11. Production AAB File
- [ ] Backend production SUDAH deploy (HTTPS!)
- [ ] Update production API URL di app
- [ ] Build AAB: `eas build --platform android --profile production`
- [ ] Test AAB di real device

---

## 🟡 RECOMMENDED (Tingkatkan peluang approval!)

### Pre-Launch Testing
- [ ] Internal testing di Play Console (add 5-10 testers)
- [ ] Test 1-2 minggu untuk cari bugs
- [ ] Fix crashes & critical issues
- [ ] Test di berbagai Android versions (6.0 - 14)

### Additional Assets
- [ ] Promo video (30 detik - 2 menit)
- [ ] 6-8 screenshots (bukan hanya 2)
- [ ] Localization (English + Indonesian descriptions)

### Documentation
- [ ] Terms of Service URL
- [ ] Help/FAQ page
- [ ] Website ready (https://cofre.app)

### Social Presence
- [ ] Instagram: @cofre.app
- [ ] Twitter/X: @cofre_app
- [ ] Facebook Page

---

## 🟢 NICE TO HAVE (Opsional tapi bagus)

### Analytics & Monitoring
- [ ] Google Analytics for Firebase
- [ ] Crashlytics setup
- [ ] Performance monitoring

### Marketing Preparation
- [ ] Press kit ready
- [ ] Launch announcement draft
- [ ] Influencer outreach list

### App Store Optimization (ASO)
- [ ] Keyword research
- [ ] Optimized title & description
- [ ] Competitive analysis

---

## 🚫 HINDARI INI! (Penyebab rejection)

### Content
- ❌ Copyrighted images/music without permission
- ❌ Misleading screenshots or description
- ❌ Fake reviews or ratings
- ❌ Inappropriate content without moderation

### Technical
- ❌ App crashes on startup
- ❌ Key features not working
- ❌ Menggunakan HTTP untuk production (harus HTTPS!)
- ❌ Debug mode enabled (APP_DEBUG=true)

### Compliance
- ❌ No privacy policy
- ❌ Collecting data without declaration
- ❌ Violating Google Play policies
- ❌ Copyright/trademark violations

---

## 📊 Submission Timeline

```
Week 1-2: Persiapan
├── Setup backend production (HTTPS)
├── Generate keystore
├── Create privacy policy
├── Design feature graphic
├── Take screenshots
└── Write store description

Week 3: Internal Testing
├── Build AAB
├── Upload to internal testing
├── Add testers
├── Collect feedback
└── Fix bugs

Week 4: Submission
├── Complete all Play Console sections
├── Upload final AAB
├── Submit for review
└── Wait 1-7 days

Week 5+: Launch!
├── App approved & published
├── Monitor crashes & reviews
├── Respond to user feedback
└── Plan updates
```

---

## 📝 Quick Reference Commands

### Generate Keystore
```bash
keytool -genkeypair -v -storetype PKCS12 \
  -keystore cofre-upload-key.keystore \
  -alias cofre-key-alias \
  -keyalg RSA \
  -keysize 2048 \
  -validity 10000
```

### Build Production AAB
```bash
cd mobile
eas build --platform android --profile production
```

### Take Screenshot (Android)
```bash
adb exec-out screencap -p > screenshot.png
```

### Check App Size
```bash
# AAB size should be < 100 MB for quick downloads
ls -lh *.aab
```

---

## 🎯 Critical Success Factors

### 1. Backend Production Ready
```
✅ HTTPS enabled (SSL certificate)
✅ APP_DEBUG=false
✅ APP_ENV=production
✅ MySQL/PostgreSQL (not SQLite!)
✅ Real SMTP email
✅ API keys rotated (new credentials)
```

### 2. App Quality
```
✅ No crashes
✅ Fast loading
✅ Smooth scrolling
✅ All features working
✅ Good UX/UI
```

### 3. Compliance
```
✅ Privacy Policy live
✅ Data Safety accurate
✅ Content moderation active
✅ User reporting works
✅ Age-appropriate content
```

### 4. Store Presence
```
✅ Professional icon
✅ Eye-catching feature graphic
✅ High-quality screenshots
✅ Compelling description
✅ Valid contact info
```

---

## 📞 Emergency Contacts

### App Rejected?
1. Read rejection email carefully
2. Fix specific issues mentioned
3. Increment versionCode in app.json
4. Re-build AAB
5. Re-submit with explanation

### Need Help?
- Google Play Support: https://support.google.com/googleplay/android-developer
- Expo Forums: https://forums.expo.dev/
- Stack Overflow: https://stackoverflow.com/questions/tagged/google-play

---

## 🎉 Final Check Before Submit

**Jawab semua dengan YES:**

- [ ] Backend production HTTPS sudah running?
- [ ] Privacy Policy URL sudah live?
- [ ] AAB file sudah di-build dan tested?
- [ ] Screenshots dan feature graphic ready?
- [ ] Store description compelling dan akurat?
- [ ] Content rating questionnaire completed?
- [ ] Data safety form filled accurately?
- [ ] Support email valid dan monitored?
- [ ] No crashes atau critical bugs?
- [ ] APP_DEBUG=false di production?

**Jika semua YES → READY TO SUBMIT! 🚀**

---

**Good luck! 🍀**

Untuk panduan detail, lihat: `PLAYSTORE_SUBMISSION.md`
