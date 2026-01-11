# ✅ FIX: Avatar Upload - Complete Solution

## 🔧 **Perubahan yang Sudah Dilakukan:**

### **1. ApiService.js - Upload Avatar Method**
✅ **Improved:**
- ✅ Proper MIME type mapping (jpg/jpeg/png/gif/webp)
- ✅ Unique filename dengan timestamp
- ✅ Better error handling
- ✅ Console logging untuk debugging
- ✅ Try-catch wrapper

### **2. ProfileScreen.js - Save Profile Function**
✅ **Enhanced:**
- ✅ Separate upload dan update functions
- ✅ Detailed error messages
- ✅ User-friendly alerts dengan opsi:
  - "Coba Lagi" - Retry upload
  - "Skip Photo" - Continue tanpa update photo
- ✅ Better console logging

### **3. Backend Storage**
✅ **Ready:**
- ✅ Storage symlink exists
- ✅ Avatars directory created
- ✅ UserController uploadAvatar method working
- ✅ Route configured dengan throttle

---

## 🎯 **Cara Test:**

### **Step 1: Start Backend** (Sudah Running)
```bash
# Backend sudah running di:
http://192.168.1.7:8000
```

### **Step 2: Test Upload dari Mobile App**

1. **Buka Profile di mobile app**
2. **Tap "Edit Profile" button** (hijau)
3. **Tap avatar/photo**
4. **Pilih photo dari gallery**
5. **Tap "Save"**

### **Step 3: Monitor Logs**

**Mobile App (Metro Bundler):**
```
📸 Uploading new avatar...
📤 Uploading avatar: {
  uri: "file:///...",
  type: "image/jpeg",
  name: "avatar_1702234567890.jpg"
}
✅ Avatar uploaded successfully
📝 Updating profile data...
```

**Backend (Laravel):**
```
POST /api/user/avatar ... 200 OK
```

---

## ❌ **Troubleshooting:**

### **Error 1: "Network Error"**
**Penyebab:** Backend tidak terhubung

**Fix:**
```bash
# Pastikan Cloudflare WARP disabled
# Run restart-mobile.bat
```

### **Error 2: "File too large"**
**Penyebab:** Photo > 5MB

**Fix:**
- Pilih photo yang lebih kecil
- Atau compress photo dulu

### **Error 3: "Invalid file type"**
**Penyebab:** Bukan file gambar

**Fix:**
- Pastikan pilih JPG/PNG/GIF
- Tidak support HEIC (iOS format)

### **Error 4: "Storage permission denied"**
**Penyebab:** App tidak punya permission

**Fix:**
```
Settings → Apps → Expo Go → Permissions → Storage → Allow
```

### **Error 5: "Failed to upload avatar"**
**Penyebab:** Backend storage issue

**Fix:**
```bash
cd backend
php artisan storage:link
mkdir -p storage/app/public/avatars
chmod -R 775 storage
```

---

## 📋 **Testing Checklist:**

- [ ] Backend server running
- [ ] Cloudflare WARP disabled
- [ ] Mobile app connected
- [ ] Storage directory exists
- [ ] Permission granted for photo library
- [ ] Photo picked successfully
- [ ] Upload shows loading indicator
- [ ] Success alert appears
- [ ] Avatar updates in UI
- [ ] Avatar persists after app restart

---

## 🎨 **Expected Behavior:**

### **Before Upload:**
```
Profile Screen:
┌─────────────────────┐
│   [Default Avatar]  │ <- Generic avatar or initials
│   John Doe          │
│   CREATOR           │
└─────────────────────┘
```

### **After Upload:**
```
Profile Screen:
┌─────────────────────┐
│   [User Photo]      │ <- Custom photo dari gallery
│   John Doe          │
│   CREATOR           │
└─────────────────────┘
```

---

## 🔍 **Check Avatar URL:**

### **Via API:**
```bash
# Get user profile
curl -X GET http://192.168.1.7:8000/api/user \
  -H "Authorization: Bearer YOUR_TOKEN"

# Response:
{
  "id": 1,
  "name": "John Doe",
  "avatar_url": "/storage/avatars/1_1702234567890.jpg",
  ...
}
```

### **Via Browser:**
```
http://192.168.1.7:8000/storage/avatars/1_1702234567890.jpg
```
Should display the uploaded photo

---

## 💡 **Tips:**

1. **Gunakan photo kecil untuk testing** (< 1MB)
2. **Check console logs** untuk detail error
3. **Try different image formats** (JPG, PNG)
4. **Clear app cache** jika avatar tidak update:
   ```bash
   npx expo start --clear
   ```

---

## 📊 **Upload Flow:**

```
User Action:
  Tap Avatar → Pick Image
         ↓
  Tap Save Button
         ↓
ProfileScreen.handleSaveProfile():
         ↓
  Check if avatarUri exists
         ↓
  Call apiService.uploadAvatar()
         ↓
ApiService.uploadAvatar():
         ↓
  Create FormData with:
  - uri: file path
  - name: avatar_timestamp.jpg
  - type: image/jpeg
         ↓
  POST /api/user/avatar
         ↓
Backend UserController.uploadAvatar():
         ↓
  Validate file (max 5MB, image)
         ↓
  Delete old avatar
         ↓
  Store new avatar in storage/app/public/avatars/
         ↓
  Update user.avatar_url
         ↓
  Return success response
         ↓
Mobile App:
         ↓
  Show success alert
         ↓
  Refresh user data
         ↓
  Update UI with new avatar
```

---

## ✅ **Verification:**

### **1. Check File Exists:**
```bash
ls -la backend/storage/app/public/avatars/
# Should show: 1_1702234567890.jpg
```

### **2. Check Database:**
```bash
cd backend
php artisan tinker
>>> User::find(1)->avatar_url
=> "/storage/avatars/1_1702234567890.jpg"
```

### **3. Check Accessible:**
```bash
curl http://192.168.1.7:8000/storage/avatars/1_1702234567890.jpg
# Should return image data
```

---

## 🎉 **Success Indicators:**

1. ✅ Photo picker opens
2. ✅ Selected photo shows in edit modal
3. ✅ Loading indicator appears during upload
4. ✅ Success alert: "Profile berhasil diperbarui!"
5. ✅ New photo displays in profile
6. ✅ Photo persists after closing app
7. ✅ Console logs show: "✅ Avatar uploaded successfully"
8. ✅ Backend logs show: "200 OK"

---

**Status:** ✅ READY TO TEST

Silakan test upload avatar sekarang!
