# 🔧 FIX UPLOAD ISSUES - Video & Stories

**Problem:**
- Upload video: "gagal mengupload, silahkan coba lagi"
- Upload story: "failed to post story. Please try again"

**Root Cause Analysis:**
Mobile app upload code is correct. Issue is on **backend server (fly.io)**.

---

## 📊 DIAGNOSIS STEPS

### 1. Check Backend Logs (PALING PENTING!)

```bash
# SSH ke fly.io dan lihat logs
fly logs -a backend-covre

# Atau lihat real-time logs
fly logs -a backend-covre --tail
```

**Cari error messages seperti:**
- `The file exceeds upload_max_filesize`
- `Maximum execution time exceeded`
- `Failed to write file to disk`
- `Permission denied`
- `No such file or directory`

---

## 🔍 LIKELY CAUSES & SOLUTIONS

### **CAUSE 1: PHP Upload Limits Too Low** ⭐ MOST LIKELY

**Problem:**
PHP default limits terlalu kecil untuk video files:
- `upload_max_filesize = 2M` (default)
- `post_max_size = 8M` (default)
- `max_execution_time = 30` (default)

**Solution:**

#### Step 1: Check current PHP limits

SSH ke fly.io:
```bash
fly ssh console -a backend-covre
```

Then run:
```bash
php -i | grep upload_max_filesize
php -i | grep post_max_size
php -i | grep max_execution_time
```

#### Step 2: Tambahkan `.user.ini` di backend root

Create file: `backend/.user.ini`

```ini
upload_max_filesize = 100M
post_max_size = 100M
max_execution_time = 300
max_input_time = 300
memory_limit = 256M
```

#### Step 3: Update `fly.toml` (if needed)

Ensure volume is mounted for persistent storage:

```toml
[[mounts]]
  source = "storage"
  destination = "/var/www/html/storage"
```

#### Step 4: Redeploy

```bash
cd backend
fly deploy
```

---

### **CAUSE 2: Missing Storage Directories**

**Problem:**
Directory `storage/app/public/videos` atau `storage/app/public/stories` tidak exist.

**Solution:**

SSH ke fly.io:
```bash
fly ssh console -a backend-covre
```

Create directories:
```bash
cd /var/www/html
mkdir -p storage/app/public/videos
mkdir -p storage/app/public/stories
mkdir -p storage/app/public/thumbnails
chmod -R 775 storage
chown -R www-data:www-data storage
```

**OR** add to backend seeder/migration to auto-create:

File: `backend/database/seeders/StorageSeeder.php`

```php
<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\File;

class StorageSeeder extends Seeder
{
    public function run()
    {
        $directories = [
            storage_path('app/public/videos'),
            storage_path('app/public/stories'),
            storage_path('app/public/thumbnails'),
            storage_path('app/public/avatars'),
        ];

        foreach ($directories as $directory) {
            if (!File::exists($directory)) {
                File::makeDirectory($directory, 0775, true);
                $this->command->info("Created: {$directory}");
            }
        }
    }
}
```

Run seeder after deploy:
```bash
fly ssh console -a backend-covre
cd /var/www/html
php artisan db:seed --class=StorageSeeder
```

---

### **CAUSE 3: Laravel File Validation**

**Problem:**
Validation rules terlalu strict atau tidak accept file types.

**Solution:**

Check `backend/app/Http/Controllers/Api/VideoController.php`:

Pastikan validation seperti ini:

```php
public function upload(Request $request)
{
    $validator = Validator::make($request->all(), [
        'video' => 'required|file|mimes:mp4,mov,avi,jpeg,jpg,png|max:102400', // 100MB
        'thumbnail' => 'required|file|mimes:jpeg,jpg,png|max:10240', // 10MB
        'menu_data' => 'required|string',
    ]);

    if ($validator->fails()) {
        return response()->json([
            'success' => false,
            'message' => 'Validation failed',
            'errors' => $validator->errors()
        ], 422);
    }

    // ... rest of upload logic
}
```

Check `backend/app/Http/Controllers/Api/StoryController.php`:

```php
public function upload(Request $request)
{
    $validator = Validator::make($request->all(), [
        'media' => 'required|file|mimes:mp4,mov,jpeg,jpg,png|max:102400', // 100MB
        'media_type' => 'required|in:image,video',
        'duration' => 'nullable|integer|min:1|max:30',
    ]);

    if ($validator->fails()) {
        return response()->json([
            'success' => false,
            'message' => 'Validation failed',
            'errors' => $validator->errors()
        ], 422);
    }

    // ... rest of upload logic
}
```

---

### **CAUSE 4: Storage Link Missing**

**Problem:**
`public/storage` symlink tidak exist, jadi uploaded files tidak accessible.

**Solution:**

SSH ke fly.io:
```bash
fly ssh console -a backend-covre
cd /var/www/html
php artisan storage:link
```

---

### **CAUSE 5: CORS Configuration**

**Problem:**
CORS tidak allow multipart/form-data uploads.

**Solution:**

Check `backend/config/cors.php`:

```php
return [
    'paths' => ['api/*'],
    'allowed_methods' => ['*'],
    'allowed_origins' => ['*'], // Or specific: ['https://your-app.com']
    'allowed_origins_patterns' => [],
    'allowed_headers' => ['*'],
    'exposed_headers' => [],
    'max_age' => 0,
    'supports_credentials' => true,
];
```

---

## 🧪 TESTING STEPS

### Test 1: Check Backend Upload Endpoint

Dari mobile, cek apakah endpoint response:

```bash
# Via browser atau Postman
GET https://backend-covre.fly.dev/api/videos
GET https://backend-covre.fly.dev/api/stories
```

Should return JSON (even if empty data).

### Test 2: Test Upload dengan cURL

SSH ke fly.io dan test upload:

```bash
fly ssh console -a backend-covre

# Create test file
echo "test" > /tmp/test.txt

# Test upload
curl -X POST https://backend-covre.fly.dev/api/videos/upload \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -F "video=@/tmp/test.txt" \
  -F "thumbnail=@/tmp/test.txt" \
  -F 'menu_data={"name":"Test","description":"Test","tags":[],"budget":"<25000","time":"lunch"}'
```

Check response for errors.

### Test 3: Monitor Logs While Testing

Terminal 1 (Logs):
```bash
fly logs -a backend-covre --tail
```

Terminal 2 (Mobile App):
- Buka app
- Try upload video atau story
- Lihat error di Terminal 1

---

## 📝 QUICK FIX CHECKLIST

Lakukan semua ini untuk memastikan upload works:

**On Fly.io:**

```bash
# 1. SSH to backend
fly ssh console -a backend-covre

# 2. Create storage directories
cd /var/www/html
mkdir -p storage/app/public/{videos,stories,thumbnails,avatars}
chmod -R 775 storage
chown -R www-data:www-data storage

# 3. Create storage link
php artisan storage:link

# 4. Check PHP limits
php -i | grep -E "upload_max_filesize|post_max_size|max_execution_time"

# 5. If limits too low, create .user.ini in root:
cat > .user.ini << 'EOF'
upload_max_filesize = 100M
post_max_size = 100M
max_execution_time = 300
max_input_time = 300
memory_limit = 256M
EOF

# 6. Restart PHP-FPM (if applicable)
# Exact command depends on fly.io setup

# 7. Exit SSH
exit
```

**Redeploy if needed:**

```bash
# If you made changes to backend code
cd C:\Users\Daffa\OneDrive\Desktop\covre\backend
fly deploy
```

---

## 🔍 DEBUG: Enable Detailed Error Logging

### Option 1: Update `.env` on fly.io

```bash
fly ssh console -a backend-covre
cd /var/www/html
nano .env
```

Change:
```env
APP_DEBUG=true
LOG_LEVEL=debug
```

Save and exit.

### Option 2: Check Laravel logs

```bash
fly ssh console -a backend-covre
cd /var/www/html
tail -f storage/logs/laravel.log
```

Try upload dari mobile, lihat error di log file.

---

## 🎯 RECOMMENDED ACTION PLAN

**STEP 1: Check logs first**
```bash
fly logs -a backend-covre --tail
```

Coba upload dari app, catat error yang muncul.

**STEP 2: Apply quick fixes**
Run semua command di "QUICK FIX CHECKLIST" di atas.

**STEP 3: Verify**
- Coba upload small file (< 5MB)
- Jika berhasil → problem solved!
- Jika gagal → lanjut ke Step 4

**STEP 4: Check code**
- Verify VideoController.php upload() method exists
- Verify StoryController.php upload() method exists
- Verify routes registered di api.php

**STEP 5: Test locally first**
Kalau deploy ke fly.io ribet, test di local dulu:

```bash
cd backend
php artisan serve --host=0.0.0.0 --port=8000
```

Update mobile `api.config.js`:
```javascript
LOCAL_PHYSICAL_DEVICE: 'http://YOUR_LOCAL_IP:8000/api',
```

Rebuild app → test upload → jika works local, berarti issue di fly.io config.

---

## 💡 MOST COMMON SOLUTION

**90% upload issues disebabkan oleh PHP limits!**

Add file: `backend/.user.ini`

```ini
upload_max_filesize = 100M
post_max_size = 100M
max_execution_time = 300
```

Redeploy:
```bash
cd backend
fly deploy
```

Done! ✅

---

## 📞 NEED MORE HELP?

Kirimkan output dari:

1. **Fly.io logs:**
   ```bash
   fly logs -a backend-covre > logs.txt
   ```

2. **PHP info:**
   ```bash
   fly ssh console -a backend-covre
   php -i | grep -E "upload_max|post_max|execution" > php_limits.txt
   ```

3. **Storage permissions:**
   ```bash
   fly ssh console -a backend-covre
   ls -la storage/app/public/
   ```

Dengan info tersebut, saya bisa kasih solusi lebih spesifik!

---

**TL;DR:**
```bash
fly ssh console -a backend-covre
cd /var/www/html
mkdir -p storage/app/public/{videos,stories,thumbnails}
chmod -R 775 storage
php artisan storage:link
echo "upload_max_filesize = 100M
post_max_size = 100M
max_execution_time = 300" > .user.ini
exit
```

**Then test upload again!** 🚀
