# 🚀 BUILD PREVIEW APK - READY TO EXECUTE

**Backend Status:** ✅ **ONLINE & CONNECTED**
**Date:** 2025-12-24
**Estimated Time:** 30-40 minutes

---

## ✅ PRE-BUILD VERIFICATION COMPLETE

### **Backend Connection Test Results:**

```bash
✅ Backend Homepage: https://backend-covre.fly.dev
   Status: 200 OK

✅ Videos Endpoint: /api/videos
   Status: 200 OK
   Response: {"current_page":1,"data":[],"total":0}
   Note: Empty data normal (belum ada video di DB)

✅ Trending Endpoint: /api/search/trending
   Status: 200 OK
   Response: {"success":true,"data":[{"query":"Nasi Goreng","count":0},...]}
   Note: Fallback data working correctly

✅ API Configuration:
   Production URL: https://backend-covre.fly.dev/api
   Auto-switch: __DEV__ ? LOCAL : PRODUCTION
```

**Conclusion:** Backend fully operational! 🎉

---

## 📋 BUILD PROCESS - EXECUTE NOW

### **STEP 1: Install EAS CLI** (if not installed)

Open Command Prompt / PowerShell:

```bash
# Check if EAS CLI installed
eas --version

# If not installed, install globally:
npm install -g eas-cli
```

**Expected output:**
```
eas-cli/12.x.x
```

---

### **STEP 2: Navigate to Mobile Directory**

```bash
cd C:\Users\Daffa\OneDrive\Desktop\covre\mobile
```

---

### **STEP 3: Login to Expo/EAS Account**

```bash
eas login
```

**What happens:**
- Opens browser for login
- OR prompts for email/password in terminal

**Expected:**
```
✔ Logged in as your-email@example.com
```

**Don't have account?**
```bash
# Create free account at expo.dev first
# Or register via: eas register
```

---

### **STEP 4: Initialize EAS Project** ⭐ CRITICAL

```bash
eas init
```

**What happens:**
1. Creates new project in your Expo account
2. Generates unique project ID
3. Auto-updates `app.json` with project ID
4. Links this mobile app to EAS build service

**Expected output:**
```
✔ What would you like to name your project?
  → cofre (default, press Enter)

✔ Created project: cofre
✔ Project ID: abc123def456 (automatically added to app.json)
```

**IMPORTANT:** Ini hanya dilakukan **SEKALI** per project!

---

### **STEP 5: Verify Configuration**

```bash
# Check if project ID updated
cat app.json | findstr projectId

# Should show:
# "projectId": "real-id-here"  (not "your-project-id-here")
```

**If still shows "your-project-id-here":**
- `eas init` belum berhasil
- Ulangi step 4

---

### **STEP 6: Build Preview APK** 🎯

```bash
eas build --profile preview --platform android
```

**What happens:**

**1. Pre-build checks:** (30 seconds)
```
› Loaded project config
› Checking credentials
› Validating configuration
```

**2. Upload source code:** (1-2 minutes)
```
› Uploading project files
› Compressing...
✔ Uploaded 45.2 MB
```

**3. Queue build:** (wait time varies)
```
› Waiting for build to start...
› Your build is queued at position #3
```

**4. Building on EAS servers:** (15-25 minutes)
```
› Build started
› Installing dependencies...
› Running Gradle tasks...
› Building APK...
› Uploading artifacts...
```

**5. Build complete:**
```
✔ Build finished!

APK: https://expo.dev/accounts/[your-account]/projects/cofre/builds/[build-id]

Download URL: https://expo.dev/artifacts/eas/[hash].apk
```

---

## ⏱️ BUILD TIMELINE

| Phase | Time | Status |
|-------|------|--------|
| Pre-build checks | 30s | Interactive |
| Upload source | 1-2 min | Interactive |
| Queue wait | 0-10 min | Wait |
| Build process | 15-25 min | Wait |
| **TOTAL** | **~20-40 min** | - |

**Note:** Build time varies based on EAS server load.

---

## 📊 BUILD PROGRESS - WHAT TO EXPECT

### **Phase 1: Pre-Build (Terminal)**
You'll see:
```
✔ Loaded local project config
✔ Android package: com.cofre.app
✔ Platform: Android
✔ Build profile: preview
✔ Using credentials from Expo servers
```

**Action:** None, just wait

---

### **Phase 2: Upload (Terminal)**
```
› Compressing project files...
▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓ 100%
✔ Uploaded to EAS Build (45.2 MB)
```

**Action:** None, wait for upload

---

### **Phase 3: Queue (Terminal)**
```
› Build queued...
› https://expo.dev/accounts/[you]/projects/cofre/builds/[id]
```

**Action:**
- Open URL in browser to watch progress
- OR wait in terminal

---

### **Phase 4: Building (Browser/Terminal)**

**In browser dashboard, you'll see:**
```
RUNNING
├─ Install dependencies (2-3 min)
├─ Prebuild Android (1-2 min)
├─ Run Gradle (5-10 min)
├─ Build APK (5-8 min)
└─ Upload artifact (1-2 min)
```

**In terminal:**
```
› Running build...
  This may take several minutes.
```

**Action:**
- Wait patiently
- You can close terminal (build continues on server)
- Check progress at expo.dev dashboard

---

### **Phase 5: Complete (Terminal/Browser)**

**Terminal:**
```
✔ Build finished!

APK download: https://expo.dev/artifacts/eas/abc123.apk

Install on Android device or share with testers.
```

**Browser:**
```
✅ BUILD SUCCESSFUL

Duration: 23 minutes
Platform: Android
Type: APK
Size: 65.4 MB

[Download APK Button]
```

---

## 📥 AFTER BUILD COMPLETES

### **Download APK:**

**Method 1: Direct Download (Fastest)**
```bash
# Copy download URL from terminal
# Open in browser
# Click Download
```

**Method 2: EAS Dashboard**
```
1. Go to: expo.dev
2. Login
3. Select "cofre" project
4. Go to "Builds"
5. Find your build
6. Click "Download"
```

**Method 3: Command Line**
```bash
eas build:list

# Find your build ID
eas build:download [build-id]
```

---

## 📱 INSTALL APK ON DEVICE

### **Option A: Direct Transfer**
```
1. Download APK to computer
2. Connect Android device via USB
3. Copy APK to device
4. On device: Open APK → Install
5. Allow "Install from unknown sources" if prompted
```

### **Option B: ADB Install**
```bash
# Enable USB debugging on device
# Connect via USB

adb install path/to/cofre-preview.apk
```

### **Option C: Share Link**
```
1. Copy download URL
2. Send to your phone (email/WhatsApp/etc)
3. Open URL on phone
4. Download & install
```

---

## ✅ POST-INSTALL TESTING

### **First Launch Test:**
```
1. Open app (Cofre icon)
2. Should see splash screen
3. Should load to Auth screen (if not logged in)
```

### **Critical Features Test:**

**1. Authentication:**
- [ ] Register new account works
- [ ] Login with account works
- [ ] Redirects to home after login

**2. Backend Connection:**
- [ ] Video feed loads (even if empty)
- [ ] Search screen opens
- [ ] Trending searches show (fallback data)
- [ ] No "Network Error" on startup

**3. Navigation:**
- [ ] Bottom tabs work (Home/Upload/Bookmarks/Profile)
- [ ] Search modal opens
- [ ] Profile screen loads

**4. Performance:**
- [ ] App starts in < 5 seconds
- [ ] No crashes
- [ ] Smooth navigation

---

## 🔍 TROUBLESHOOTING

### **Issue: Build fails - Credentials error**
```bash
# Solution: Clear and reconfigure
eas credentials

# Select Android
# Select "Remove credentials"
# Rebuild
```

---

### **Issue: Build fails - Gradle error**
```bash
# Check build logs in browser
# Usually dependency issues

# Solution:
cd mobile
rm -rf node_modules
npm install
eas build --profile preview --platform android
```

---

### **Issue: "eas: command not found"**
```bash
# Install EAS CLI globally
npm install -g eas-cli

# Verify
eas --version
```

---

### **Issue: APK won't install - "App not installed"**
**Causes:**
- Old version already installed
- Signature mismatch
- Insufficient storage

**Solutions:**
1. Uninstall old version first
2. Clear storage space
3. Enable "Unknown sources" in settings

---

### **Issue: App crashes on startup**
**Check:**
1. Backend URL correct? (should be https://backend-covre.fly.dev/api)
2. Internet connection?
3. Check device logs:
   ```bash
   adb logcat | grep cofre
   ```

---

## 📊 BUILD SUCCESS INDICATORS

**✅ Good build:**
```
✔ Build finished!
✔ APK size: 50-70 MB (normal)
✔ Build time: 15-30 minutes (normal)
✔ No errors in build log
✔ Download link works
```

**❌ Failed build:**
```
✖ Build failed
✖ Check logs for errors
✖ Common: Gradle, credentials, or dependency errors
```

---

## 🎯 EXPECTED RESULTS

### **After successful build & install:**

**✅ App opens successfully**
**✅ Backend connected (backend-covre.fly.dev)**
**✅ Can login/register**
**✅ Can navigate screens**
**✅ API calls work (even if empty data)**

**Note:** Empty data normal karena:
- No videos uploaded yet
- No users registered yet
- Database fresh

---

## 🚀 READY TO BUILD?

**Run these commands in order:**

```bash
# 1. Install EAS CLI (if needed)
npm install -g eas-cli

# 2. Navigate to project
cd C:\Users\Daffa\OneDrive\Desktop\covre\mobile

# 3. Login to EAS
eas login

# 4. Initialize project
eas init

# 5. Build preview APK
eas build --profile preview --platform android

# 6. Wait 20-40 minutes

# 7. Download APK when ready

# 8. Install on device & test
```

---

## 📞 NEED HELP?

**Check build status:**
```bash
eas build:list
eas build:view [build-id]
```

**Cancel build:**
```bash
eas build:cancel [build-id]
```

**View build logs:**
```bash
eas build:view [build-id] --logs
```

---

## ✨ FINAL CHECKLIST

Before clicking build:
- [x] Backend online ✅
- [x] Backend URL configured ✅
- [x] Dependencies installed ✅
- [ ] EAS CLI installed (check now)
- [ ] EAS account logged in (do now)
- [ ] Project initialized (eas init)
- [ ] Ready to wait 30 minutes

---

**Everything is READY! Execute the commands above and you're good to go!** 🚀

**Timeline:**
- Commands: 5 minutes
- Build wait: 20-40 minutes
- Download & install: 5 minutes
- Testing: 15-30 minutes
- **Total: ~1-1.5 hours**

**Good luck!** 🎉
