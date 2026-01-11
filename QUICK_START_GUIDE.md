# ⚡ QUICK START GUIDE - COMPILE & TEST

**5 Steps to Production Build**

---

## 🎯 STEP 1: Backend Setup (30-60 min)

### **A. Implement Trending Searches**
Follow: `BACKEND_TRENDING_SEARCHES_PROMPT.md`

Quick summary:
```bash
# 1. Create 2 files (migration + model)
# 2. Update SearchController (add 4 methods)
# 3. Update routes (add 4 endpoints)
# 4. Deploy to Fly.io

fly deploy
fly ssh console
php artisan migrate --force
exit
```

### **B. Test Backend**
```bash
# Quick test
curl https://backend-covre.fly.dev/api/videos
curl https://backend-covre.fly.dev/api/search/trending

# Should return JSON, not 404
```

✅ **Backend ready!**

---

## 🎯 STEP 2: Initialize EAS (2 min)

```bash
cd mobile

# Login (first time only)
eas login

# Initialize project
eas init

# This creates project ID in app.json
```

✅ **EAS configured!**

---

## 🎯 STEP 3: Test with Dev Mode (15 min)

```bash
cd mobile

# Start Expo
npm start

# Scan QR with Expo Go app
# Test critical features:
# - Login/Register
# - Video feed
# - Search
# - Upload
```

**If errors:** Fix before building!

✅ **App tested!**

---

## 🎯 STEP 4: Build Preview APK (30 min)

```bash
cd mobile

# Build preview APK
eas build --profile preview --platform android

# Wait ~20-30 minutes
# Download APK when ready
```

✅ **APK built!**

---

## 🎯 STEP 5: Test APK on Device (30 min)

```bash
# Install APK on Android device
# Test all critical features

# Critical tests:
# - App opens
# - Login works
# - Video feed loads
# - Search works
# - Upload works
# - No crashes
```

✅ **APK tested!**

---

## 🚀 PRODUCTION BUILD (When Ready)

```bash
cd mobile

# Build production AAB
eas build --profile production --platform android

# Wait ~30-40 minutes
# Submit to Play Store
```

---

## 📋 QUICK CHECKLIST

**Before Building:**
- [ ] Backend deployed & tested ✅
- [ ] `eas init` done ✅
- [ ] Tested in dev mode ✅
- [ ] No critical bugs ✅

**After Preview Build:**
- [ ] APK installed on device ✅
- [ ] All features working ✅
- [ ] Performance acceptable ✅
- [ ] Ready for production ✅

---

## 🆘 QUICK TROUBLESHOOTING

**Backend fails:**
```bash
fly status
fly logs
```

**Build fails:**
```bash
eas build:list
eas build:view [id]
```

**App crashes:**
- Check backend URL in `api.config.js`
- Check internet connection
- Check app logs

---

## 📚 DETAILED GUIDES

- 📄 **Backend:** `BACKEND_TRENDING_SEARCHES_PROMPT.md`
- 📄 **Mobile:** `MOBILE_PRE_COMPILE_READY.md`
- 📄 **Testing:** `MOBILE_FEATURE_TESTING_CHECKLIST.md`
- 📄 **Full Report:** `FINAL_PRE_BUILD_REPORT.md`

---

## ⏱️ TOTAL TIME

| Step | Time |
|------|------|
| Backend setup | 30-60 min |
| EAS init | 2 min |
| Dev testing | 15 min |
| Preview build | 30 min |
| APK testing | 30 min |
| **TOTAL** | **~2 hours** |

---

## ✨ READY TO START?

1. Start with backend
2. Then mobile
3. Test thoroughly
4. Ship to production!

🚀 **Good luck!**
