# 🚀 BACKEND TRENDING SEARCHES - IMPLEMENTATION GUIDE

**Untuk:** Backend Laravel yang sudah deploy di Fly.io
**Fitur:** Dynamic Trending Searches berdasarkan user behavior
**Tanggal:** 2025-12-24

---

## 📋 OVERVIEW

Implementasi ini akan menambahkan 4 komponen:
1. **Migration** - Create table `search_logs`
2. **Model** - `SearchLog` model dengan helper methods
3. **Controller** - Update `SearchController` dengan 4 methods baru
4. **Routes** - Add 4 API endpoints baru

---

## 1️⃣ CREATE MIGRATION FILE

### **File:** `database/migrations/2025_12_24_000001_create_search_logs_table.php`

**Lokasi:** `your-backend/database/migrations/`

**Isi file lengkap:**

```php
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('search_logs', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->nullable()->constrained()->onDelete('set null');
            $table->string('query');
            $table->string('type')->default('general'); // general, user, video
            $table->ipAddress('ip_address')->nullable();
            $table->timestamp('created_at')->useCurrent();

            // Indexes for performance
            $table->index(['query', 'created_at']);
            $table->index('created_at');
            $table->index('user_id');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('search_logs');
    }
};
```

**Command setelah buat file:**
```bash
php artisan migrate
```

---

## 2️⃣ CREATE MODEL FILE

### **File:** `app/Models/SearchLog.php`

**Lokasi:** `your-backend/app/Models/`

**Isi file lengkap:**

```php
<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class SearchLog extends Model
{
    use HasFactory;

    /**
     * The table associated with the model.
     */
    protected $table = 'search_logs';

    /**
     * Indicates if the model should be timestamped.
     * Only created_at, no updated_at
     */
    public $timestamps = false;

    /**
     * The attributes that are mass assignable.
     */
    protected $fillable = [
        'user_id',
        'query',
        'type',
        'ip_address',
    ];

    /**
     * The attributes that should be cast.
     */
    protected $casts = [
        'created_at' => 'datetime',
    ];

    /**
     * Get the user that performed the search.
     */
    public function user()
    {
        return $this->belongsTo(User::class);
    }

    /**
     * Log a search query
     */
    public static function logSearch($query, $userId = null, $type = 'general', $ipAddress = null)
    {
        // Don't log empty queries
        if (empty(trim($query))) {
            return null;
        }

        return self::create([
            'user_id' => $userId,
            'query' => trim($query),
            'type' => $type,
            'ip_address' => $ipAddress,
        ]);
    }

    /**
     * Get trending searches
     */
    public static function getTrending($days = 7, $limit = 10)
    {
        return self::where('created_at', '>=', now()->subDays($days))
            ->select('query', \DB::raw('count(*) as search_count'))
            ->groupBy('query')
            ->orderBy('search_count', 'desc')
            ->limit($limit)
            ->get()
            ->map(function ($item) {
                return [
                    'query' => $item->query,
                    'count' => $item->search_count,
                ];
            });
    }

    /**
     * Get user's recent searches
     */
    public static function getUserRecent($userId, $limit = 10)
    {
        return self::where('user_id', $userId)
            ->select('query')
            ->distinct()
            ->orderBy('created_at', 'desc')
            ->limit($limit)
            ->pluck('query');
    }
}
```

---

## 3️⃣ UPDATE SEARCHCONTROLLER

### **File:** `app/Http/Controllers/Api/SearchController.php`

**⚠️ PENTING:** Jangan replace semua isi file! Hanya **TAMBAHKAN** code berikut.

### **Step A: Update Imports (di bagian atas file)**

**Cari baris ini:**
```php
namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Models\Video;
use Illuminate\Http\Request;
```

**Ganti jadi:**
```php
namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Models\Video;
use App\Models\SearchLog;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;
```

---

### **Step B: Update Method `search()` - Tambah Logging**

**Cari method `search()` yang sudah ada, kemudian CARI bagian ini (biasanya di akhir method sebelum return):**

```php
        return response()->json([
            'users' => $users,
            'videos' => $videos,
        ]);
    }
```

**Ganti bagian itu jadi:**

```php
        // Log the search query (non-blocking)
        try {
            SearchLog::logSearch($query, $currentUserId, 'general', $request->ip());
        } catch (\Exception $e) {
            // Silent fail - don't break search if logging fails
            Log::error('Search logging failed: ' . $e->getMessage());
        }

        return response()->json([
            'users' => $users,
            'videos' => $videos,
        ]);
    }
```

---

### **Step C: Tambah 4 Methods Baru (di akhir class, sebelum closing brace)**

**Cari closing brace terakhir dari class SearchController:**
```php
    }
}
```

**SEBELUM closing brace `}` terakhir, tambahkan 4 methods ini:**

```php
    /**
     * Get trending searches
     *
     * @return \Illuminate\Http\JsonResponse
     */
    public function getTrending(Request $request)
    {
        try {
            $days = $request->input('days', 7); // Default 7 days
            $limit = $request->input('limit', 10); // Default 10 results

            // Validate inputs
            $days = min(max($days, 1), 30); // Between 1 and 30 days
            $limit = min(max($limit, 5), 20); // Between 5 and 20 results

            $trending = SearchLog::getTrending($days, $limit);

            // Fallback to default if no trending searches
            if ($trending->isEmpty()) {
                $trending = collect([
                    ['query' => 'Nasi Goreng', 'count' => 0],
                    ['query' => 'Ayam Geprek', 'count' => 0],
                    ['query' => 'Dessert Box', 'count' => 0],
                    ['query' => 'Resep Murah', 'count' => 0],
                    ['query' => 'Street Food Jakarta', 'count' => 0],
                ]);
            }

            return response()->json([
                'success' => true,
                'data' => $trending,
                'period_days' => $days,
            ]);
        } catch (\Exception $e) {
            Log::error('Error getting trending searches: ' . $e->getMessage());

            // Return fallback data on error
            return response()->json([
                'success' => true,
                'data' => [
                    ['query' => 'Nasi Goreng', 'count' => 0],
                    ['query' => 'Ayam Geprek', 'count' => 0],
                    ['query' => 'Dessert Box', 'count' => 0],
                    ['query' => 'Resep Murah', 'count' => 0],
                    ['query' => 'Street Food Jakarta', 'count' => 0],
                ],
                'period_days' => 7,
            ]);
        }
    }

    /**
     * Log a search query
     *
     * @param \Illuminate\Http\Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function logSearch(Request $request)
    {
        try {
            $validated = $request->validate([
                'query' => 'required|string|max:255',
                'type' => 'nullable|string|in:general,user,video',
            ]);

            $userId = auth()->id();
            $ipAddress = $request->ip();

            SearchLog::logSearch(
                $validated['query'],
                $userId,
                $validated['type'] ?? 'general',
                $ipAddress
            );

            return response()->json([
                'success' => true,
                'message' => 'Search logged successfully',
            ]);
        } catch (\Exception $e) {
            Log::error('Error logging search: ' . $e->getMessage());

            // Don't fail the request if logging fails
            return response()->json([
                'success' => true,
                'message' => 'Search logged (silent fail)',
            ]);
        }
    }

    /**
     * Get user's recent searches
     *
     * @param \Illuminate\Http\Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function getRecentSearches(Request $request)
    {
        try {
            $userId = auth()->id();
            $limit = $request->input('limit', 10);
            $limit = min(max($limit, 5), 20); // Between 5 and 20

            if (!$userId) {
                return response()->json([
                    'success' => true,
                    'data' => [],
                ]);
            }

            $recent = SearchLog::getUserRecent($userId, $limit);

            return response()->json([
                'success' => true,
                'data' => $recent,
            ]);
        } catch (\Exception $e) {
            Log::error('Error getting recent searches: ' . $e->getMessage());

            return response()->json([
                'success' => true,
                'data' => [],
            ]);
        }
    }

    /**
     * Clear user's search history
     *
     * @return \Illuminate\Http\JsonResponse
     */
    public function clearHistory()
    {
        try {
            $userId = auth()->id();

            if (!$userId) {
                return response()->json([
                    'success' => false,
                    'message' => 'Unauthorized',
                ], 401);
            }

            SearchLog::where('user_id', $userId)->delete();

            return response()->json([
                'success' => true,
                'message' => 'Search history cleared successfully',
            ]);
        } catch (\Exception $e) {
            Log::error('Error clearing search history: ' . $e->getMessage());

            return response()->json([
                'success' => false,
                'message' => 'Failed to clear search history',
            ], 500);
        }
    }
```

**Jadi struktur akhir class SearchController:**
```php
class SearchController extends Controller
{
    public function search(Request $request)
    {
        // ... existing code ...
        // (dengan tambahan logging di akhir)
    }

    // 4 methods baru di sini ⬇️
    public function getTrending(Request $request) { ... }
    public function logSearch(Request $request) { ... }
    public function getRecentSearches(Request $request) { ... }
    public function clearHistory() { ... }
}
```

---

## 4️⃣ UPDATE ROUTES

### **File:** `routes/api.php`

**⚠️ PENTING:** Tambahkan routes di tempat yang tepat!

### **Step A: Tambah Public Route (untuk Trending)**

**Cari section PUBLIC ENDPOINTS, biasanya ada comment seperti ini:**
```php
// ========== PUBLIC ENDPOINTS ==========
Route::get('/videos', [VideoController::class, 'index'])...
Route::get('/search', [SearchController::class, 'search'])...
```

**Tambahkan SETELAH route `/search`:**

```php
Route::get('/search/trending', [SearchController::class, 'getTrending'])->middleware('throttle:60,1');
```

**Jadi jadi seperti:**
```php
// ========== PUBLIC ENDPOINTS ==========
Route::get('/videos', [VideoController::class, 'index'])->middleware('throttle:60,1');
Route::get('/search', [SearchController::class, 'search'])->middleware('throttle:30,1');
Route::get('/search/trending', [SearchController::class, 'getTrending'])->middleware('throttle:60,1'); // ← TAMBAH INI
```

---

### **Step B: Tambah Authenticated Routes**

**Cari section auth routes, biasanya ada:**
```php
Route::middleware('auth:sanctum')->group(function () {
    // ... existing routes ...

    // Friends
    Route::get('/friends', [UserController::class, 'friends']);
```

**Tambahkan SEBELUM route `/friends` (atau section lain yang cocok):**

```php
    // Search
    Route::post('/search/log', [SearchController::class, 'logSearch'])->middleware('throttle:60,1');
    Route::get('/search/recent', [SearchController::class, 'getRecentSearches'])->middleware('throttle:60,1');
    Route::delete('/search/history', [SearchController::class, 'clearHistory'])->middleware('throttle:10,1');
```

**Jadi seperti:**
```php
Route::middleware('auth:sanctum')->group(function () {
    // ... existing routes ...

    // Search (← TAMBAH SECTION INI)
    Route::post('/search/log', [SearchController::class, 'logSearch'])->middleware('throttle:60,1');
    Route::get('/search/recent', [SearchController::class, 'getRecentSearches'])->middleware('throttle:60,1');
    Route::delete('/search/history', [SearchController::class, 'clearHistory'])->middleware('throttle:10,1');

    // Friends
    Route::get('/friends', [UserController::class, 'friends']);
    // ... rest of routes ...
});
```

---

## ✅ VERIFICATION CHECKLIST

Setelah implement semua, pastikan:

- [ ] File `2025_12_24_000001_create_search_logs_table.php` created
- [ ] File `SearchLog.php` model created
- [ ] `SearchController.php` updated (imports + 4 new methods + logging in search())
- [ ] `routes/api.php` updated (1 public + 3 auth routes)
- [ ] Run `php artisan migrate` (local test)
- [ ] No syntax errors (`php artisan route:list`)

---

## 🚀 DEPLOYMENT COMMANDS

### **Local Testing:**
```bash
# Test migration
php artisan migrate

# Check routes registered
php artisan route:list | grep search

# Expected output:
# GET|HEAD  api/search/trending
# POST      api/search/log
# GET|HEAD  api/search/recent
# DELETE    api/search/history
# GET|HEAD  api/search
```

### **Deploy to Fly.io:**
```bash
# 1. Commit changes
git add .
git commit -m "Add trending searches feature"

# 2. Deploy
fly deploy

# 3. SSH and run migration
fly ssh console
php artisan migrate --force
exit
```

---

## 🧪 TESTING ENDPOINTS

### **Test 1: Trending (Public)**
```bash
curl https://backend-covre.fly.dev/api/search/trending
```

**Expected Response:**
```json
{
  "success": true,
  "data": [
    {"query": "Nasi Goreng", "count": 0},
    {"query": "Ayam Geprek", "count": 0}
  ],
  "period_days": 7
}
```

---

### **Test 2: Log Search (Auth Required)**
```bash
curl -X POST https://backend-covre.fly.dev/api/search/log \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -H "Content-Type: application/json" \
  -d '{"query": "nasi goreng"}'
```

**Expected Response:**
```json
{
  "success": true,
  "message": "Search logged successfully"
}
```

---

### **Test 3: Recent Searches (Auth)**
```bash
curl https://backend-covre.fly.dev/api/search/recent \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

**Expected Response:**
```json
{
  "success": true,
  "data": ["nasi goreng", "ayam geprek"]
}
```

---

## 📝 SUMMARY

**4 Files to Create/Update:**

1. ✅ `database/migrations/2025_12_24_000001_create_search_logs_table.php` **(NEW)**
2. ✅ `app/Models/SearchLog.php` **(NEW)**
3. ✅ `app/Http/Controllers/Api/SearchController.php` **(UPDATE)**
4. ✅ `routes/api.php` **(UPDATE)**

**4 New Endpoints:**

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| GET | `/api/search/trending` | No | Get trending searches |
| POST | `/api/search/log` | Yes | Log search query |
| GET | `/api/search/recent` | Yes | Get user's recent |
| DELETE | `/api/search/history` | Yes | Clear history |

---

## ⚠️ IMPORTANT NOTES

1. **Jangan replace existing code** - hanya tambahkan!
2. **Pastikan SearchController class** sudah ada sebelumnya
3. **Test di local** dulu sebelum deploy
4. **Backup database** sebelum migrate production
5. **Check Laravel version** - guide ini untuk Laravel 10+

---

## 🆘 TROUBLESHOOTING

### **Error: Class 'SearchLog' not found**
**Fix:** Pastikan `use App\Models\SearchLog;` ada di SearchController

### **Error: Table 'search_logs' doesn't exist**
**Fix:** Run `php artisan migrate` atau `php artisan migrate --force` (production)

### **Error: Route not found**
**Fix:** Run `php artisan route:clear` dan `php artisan route:cache`

### **Error: Syntax error**
**Fix:** Check closing braces di SearchController - pastikan struktur class benar

---

## ✨ DONE!

Setelah semua step selesai, mobile app akan otomatis gunakan trending searches dari backend!

**Questions?** Check `TRENDING_SEARCHES_IMPLEMENTATION.md` untuk detail lengkap.

---

**Created:** 2025-12-24
**Version:** 1.0
**For:** Laravel Backend @ Fly.io
