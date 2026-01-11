# 🔧 TROUBLESHOOTING: Network Error di Mobile App

## 🚨 Masalah: Network Error saat load video

Error log yang muncul:
```
ERROR  Network Error: Network Error
LOG  🔄 Retrying request... Attempt 1/3
LOG  ⏳ Waiting 2000ms before retry...
```

## ✅ SOLUSI

### 1. **Matikan Cloudflare WARP** (PENTING!)

Anda menggunakan **Cloudflare WARP** yang terdeteksi di `ipconfig`:
```
Unknown adapter CloudflareWARP:
   IPv4 Address. . . . . . . . . . . : 172.16.0.2
```

**Cloudflare WARP memblokir koneksi ke localhost/local network!**

**Cara matikan:**
1. Klik icon Cloudflare WARP di system tray (pojok kanan bawah)
2. Klik tombol **"Disconnect"** atau **"Turn Off"**
3. Tunggu sampai status berubah jadi **"Disconnected"**

### 2. **Pastikan Backend Running**

Backend sudah running di `http://192.168.1.7:8000`

Cek di browser: http://localhost:8000/api

Harusnya tampil halaman Laravel atau JSON response.

### 3. **Test Koneksi Manual**

Buka PowerShell dan jalankan:
```powershell
curl http://localhost:8000/api
```

Jika sukses, harusnya ada response dari Laravel.

### 4. **Allow di Windows Firewall**

Jika masih error, allow PHP di Windows Firewall:

1. Buka **Windows Defender Firewall** > **Allow an app through firewall**
2. Cari **PHP** atau **artisan serve**
3. Centang **Private** dan **Public**
4. Klik **OK**

### 5. **Restart Metro Bundler**

Setelah matikan Cloudflare WARP:

1. Stop Metro bundler (Ctrl+C di terminal npm start)
2. Stop backend server (Ctrl+C di terminal php artisan serve)
3. Start backend lagi:
   ```bash
   cd backend
   php artisan serve --host=0.0.0.0 --port=8000
   ```
4. Start Metro bundler lagi:
   ```bash
   cd mobile
   npm start
   ```
5. Refresh app (shake device > Reload)

## 🎯 Penjelasan Teknis

### Kenapa Harus Matikan Cloudflare WARP?

Cloudflare WARP adalah VPN yang:
- Mengenkripsi semua traffic internet
- Routing semua koneksi lewat server Cloudflare
- **MEMBLOKIR koneksi ke localhost dan local network (192.168.x.x)**

Saat mobile app coba connect ke `http://192.168.1.7:8000`:
- Request di-route lewat Cloudflare
- Cloudflare tidak bisa access local network Anda
- Result: **Network Error**

### Alternatif Jika Tidak Bisa Matikan WARP

Jika Anda HARUS pakai Cloudflare WARP (misal untuk kerja):

#### Option 1: Exclude Local Network
1. Buka Cloudflare WARP Settings
2. Preferences > Connection
3. Add ke **Exclude from WARP**:
   - `192.168.1.0/24` (seluruh local network)
   - `localhost`
   - `127.0.0.1`

#### Option 2: Deploy Backend ke Internet
Deploy backend ke hosting (gratis):
- **Railway.app** (https://railway.app)
- **Render.com** (https://render.com)
- **Fly.io** (https://fly.io)

Kemudian update `mobile/src/config/api.config.js`:
```javascript
PRODUCTION: 'https://your-app.railway.app/api'
```

## 📱 Cek IP Address Mobile Device

Pastikan mobile device di **network yang sama** dengan komputer:

### Android:
Settings > Wi-Fi > Tap connected network > IP address

### iOS:
Settings > Wi-Fi > Tap (i) icon > IP Address

**IP harus dimulai dengan 192.168.1.xxx** (sama dengan komputer)

## ✅ Checklist Troubleshooting

- [ ] Cloudflare WARP sudah dimatikan/disconnect
- [ ] Backend running di http://localhost:8000
- [ ] Test `curl http://localhost:8000/api` berhasil
- [ ] Mobile device terhubung ke Wi-Fi yang sama
- [ ] IP mobile dimulai dengan 192.168.1.xxx
- [ ] Windows Firewall allow PHP
- [ ] Metro bundler sudah direstart
- [ ] App sudah di-reload (shake > Reload)

## 🆘 Jika Masih Error

Kirim output dari command ini:

```powershell
# 1. Cek IP address
ipconfig

# 2. Cek backend running
netstat -ano | findstr :8000

# 3. Test koneksi
curl http://localhost:8000/api

# 4. Test dari IP
curl http://192.168.1.7:8000/api
```

---

## ✨ Update Terbaru (7 Des 2025)

Saya sudah update konfigurasi API untuk prioritas `localhost`:

**File**: `mobile/src/config/api.config.js`

Sekarang mobile app akan coba connect ke:
1. `http://localhost:8000/api` (untuk emulator)
2. Fallback ke `http://192.168.1.7:8000/api` (untuk physical device)

Jika pakai **Android Emulator**, otomatis pakai `localhost`.
Jika pakai **Physical Device**, otomatis pakai `192.168.1.7`.

---

**PENTING**: Matikan Cloudflare WARP adalah solusi paling cepat dan efektif!
