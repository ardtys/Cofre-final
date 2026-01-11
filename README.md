# Cofre - Discover Culinary Recipes

![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)
![Platform](https://img.shields.io/badge/platform-iOS%20%7C%20Android-lightgrey.svg)

Cofre adalah aplikasi berbasis video pendek yang memungkinkan pengguna untuk menemukan dan berbagi resep kuliner yang luar biasa. Bergabunglah dengan komunitas Cofre untuk menjelajahi resep makanan, tutorial memasak, dan ide menu dari kreator berbakat.

## 📋 Daftar Isi

- [Fitur Utama](#-fitur-utama)
- [Arsitektur Sistem](#-arsitektur-sistem)
- [Prasyarat](#-prasyarat)
- [Instalasi](#-instalasi)
- [Konfigurasi](#-konfigurasi)
- [Menjalankan Aplikasi](#-menjalankan-aplikasi)
- [Struktur Proyek](#-struktur-proyek)
- [Teknologi yang Digunakan](#-teknologi-yang-digunakan)
- [API Documentation](#-api-documentation)
- [Fitur Unggulan](#-fitur-unggulan)
- [Testing](#-testing)
- [Deployment](#-deployment)
- [Kontribusi](#-kontribusi)
- [Lisensi](#-lisensi)

## ✨ Fitur Utama

### 🎥 Video & Konten
- **Short Video Format**: Upload dan tonton video resep pendek bergaya TikTok/Reels
- **Video Feed**: Scroll vertikal dengan autoplay untuk pengalaman yang mulus
- **Thumbnails**: Generate thumbnail otomatis dari video

### 👥 Sosial Media
- **Follow System**: Ikuti kreator favorit Anda
- **Like & Comment**: Berinteraksi dengan konten
- **Share**: Bagikan video ke platform lain
- **Repost**: Repost video dari pengguna lain
- **Notifications**: Notifikasi real-time untuk interaksi
- **User Tagging**: Tag pengguna lain dalam video

### 🤖 AI Features
- **Calorie Scanner**: Scan makanan dan dapatkan estimasi kalori menggunakan AI
- **AI-powered Analysis**: Analisis nutrisi makanan otomatis
- **Smart Recommendations**: Rekomendasi video berdasarkan preferensi

### 📚 Manajemen Konten
- **Bookmarks**: Simpan video favorit
- **Playlists**: Buat dan kelola playlist resep
- **Search**: Pencarian video, pengguna, dan tag
- **Trending**: Temukan konten yang sedang viral
- **Menu Data**: Informasi detail resep dan bahan

### 🛡️ Moderasi & Keamanan
- **Content Moderation**: Sistem moderasi konten otomatis
- **Report System**: Laporkan konten yang tidak pantas
- **Block Users**: Blokir pengguna yang mengganggu
- **Privacy Settings**: Kontrol privasi akun
- **Data Management**: Kelola data pribadi Anda


## 🏗️ Arsitektur Sistem

Proyek ini menggunakan arsitektur **Client-Server** dengan dua komponen utama:

```
covre/
├── mobile/          # React Native (Expo) - Mobile App
└── backend/         # Laravel 11 - REST API Server
```

### Backend (Laravel)
- **Framework**: Laravel 11
- **Database**: SQLite (Development) / MySQL (Production)
- **Storage**: AWS S3 untuk media files
- **Authentication**: Laravel Sanctum (Token-based)
- **Admin Panel**: Filament 3.0

### Mobile (React Native)
- **Framework**: React Native 0.81 dengan Expo 54
- **Navigation**: React Navigation 7
- **State Management**: Context API
- **Styling**: NativeWind (TailwindCSS)
- **Video Player**: Expo Video

## 📦 Prasyarat

Sebelum memulai, pastikan Anda telah menginstal:

### Untuk Backend:
- **PHP** >= 8.2
- **Composer** (PHP Package Manager)
- **Node.js** >= 18.x dan npm
- **SQLite** (atau MySQL untuk production)
- **AWS Account** (untuk S3 storage)

### Untuk Mobile:
- **Node.js** >= 18.x
- **npm** atau **yarn**
- **Expo CLI**: `npm install -g expo-cli`
- **Android Studio** (untuk Android development)
- **Xcode** (untuk iOS development - Mac only)
- **EAS CLI** (optional): `npm install -g eas-cli`

## 🚀 Instalasi

### 1️⃣ Clone Repository

```bash
git clone <repository-url>
cd covre
```

### 2️⃣ Setup Backend

```bash
cd backend

# Install PHP dependencies
composer install

# Install Node dependencies
npm install

# Copy environment file
cp .env.example .env

# Generate application key
php artisan key:generate

# Create database
touch database/database.sqlite

# Run migrations
php artisan migrate

# (Optional) Seed database dengan data dummy
php artisan db:seed

# Link storage
php artisan storage:link
```

### 3️⃣ Setup Mobile

```bash
cd mobile

# Install dependencies
npm install

# Copy environment file
cp .env.local.example .env.local
```

## ⚙️ Konfigurasi

### Backend Configuration

Edit file `backend/.env`:

```env
# Application
APP_NAME="Cofre API"
APP_ENV=local
APP_DEBUG=true
APP_URL=http://localhost:8000

# Database
DB_CONNECTION=sqlite
# Atau gunakan MySQL:
# DB_CONNECTION=mysql
# DB_HOST=127.0.0.1
# DB_PORT=3306
# DB_DATABASE=cofre
# DB_USERNAME=root
# DB_PASSWORD=

# AWS S3 Configuration (Required for media upload)
AWS_ACCESS_KEY_ID=your_access_key
AWS_SECRET_ACCESS_KEY=your_secret_key
AWS_DEFAULT_REGION=us-east-1
AWS_BUCKET=your_bucket_name
AWS_USE_PATH_STYLE_ENDPOINT=false

# Queue (for background jobs)
QUEUE_CONNECTION=database

# Mail (for notifications)
MAIL_MAILER=smtp
MAIL_HOST=smtp.mailtrap.io
MAIL_PORT=2525
MAIL_USERNAME=null
MAIL_PASSWORD=null
```

### Mobile Configuration

Edit file `mobile/.env.local`:

```env
# Backend API URL
# Ganti dengan IP address komputer Anda
# Windows: ipconfig
# Mac/Linux: ifconfig atau ip addr show
LOCAL_API_URL=http://192.168.1.7:8000/api

# Production API URL (optional)
# PRODUCTION_API_URL=https://api.yourdomain.com/api
```

**Penting**: Untuk development, gunakan IP address komputer Anda, bukan `localhost`, agar mobile device/emulator bisa mengakses backend.

### AWS S3 Setup

1. Buat S3 Bucket di AWS Console
2. Set bucket policy untuk public read access (untuk media files)
3. Buat IAM User dengan akses S3
4. Copy Access Key dan Secret Key ke `.env`

## 🎮 Menjalankan Aplikasi

### Backend Server

```bash
cd backend

# Metode 1: Menggunakan Laravel development server
php artisan serve

# Metode 2: Menggunakan composer script (recommended)
# Menjalankan server, queue, logs, dan vite secara bersamaan
composer run dev

# Metode 3: Manual dengan beberapa terminal
# Terminal 1 - Web server
php artisan serve

# Terminal 2 - Queue worker (untuk background jobs)
php artisan queue:listen

# Terminal 3 - Logs
php artisan pail

# Terminal 4 - Frontend assets (jika ada)
npm run dev
```

Backend akan berjalan di: `http://localhost:8000`

**Admin Panel** (Filament): `http://localhost:8000/admin`

### Mobile App

```bash
cd mobile

# Start Expo development server
npm start

# Atau langsung run di platform tertentu:
npm run android    # Run di Android emulator/device
npm run ios        # Run di iOS simulator (Mac only)
npm run web        # Run di web browser
```

**Tips Development:**
- Gunakan Expo Go app di smartphone untuk testing
- Scan QR code yang muncul setelah `npm start`
- Pastikan smartphone dan komputer di network yang sama
- Gunakan `npm run android` untuk testing di emulator

## 📁 Struktur Proyek

### Backend Structure

```
backend/
├── app/
│   ├── Filament/              # Admin panel resources
│   │   ├── Resources/         # CRUD resources
│   │   └── Pages/             # Custom pages
│   ├── Http/
│   │   └── Controllers/
│   │       └── Api/           # API Controllers
│   │           ├── AuthController.php
│   │           ├── VideoController.php
│   │           ├── UserController.php
│   │           ├── LikeController.php
│   │           ├── CommentController.php
│   │           ├── StoryController.php
│   │           ├── HighlightController.php
│   │           ├── BookmarkController.php
│   │           ├── PlaylistController.php
│   │           ├── SearchController.php
│   │           ├── TagController.php
│   │           ├── FollowController.php
│   │           ├── AiController.php
│   │           ├── ModerationController.php
│   │           └── SettingsController.php
│   ├── Models/                # Eloquent Models
│   │   ├── User.php
│   │   ├── Video.php
│   │   ├── Story.php
│   │   ├── Comment.php
│   │   ├── Like.php
│   │   ├── Bookmark.php
│   │   ├── Playlist.php
│   │   ├── Follow.php
│   │   ├── Notification.php
│   │   └── ...
│   └── Services/              # Business logic services
├── database/
│   ├── migrations/            # Database migrations
│   └── seeders/               # Database seeders
├── routes/
│   ├── api.php               # API routes
│   └── web.php               # Web routes
├── config/                    # Configuration files
├── public/                    # Public assets
└── storage/                   # File storage
```

### Mobile Structure

```
mobile/
├── src/
│   ├── components/           # Reusable components
│   │   ├── CommentModal.js
│   │   ├── ShareModal.js
│   │   ├── VideoPreviewModal.js
│   │   ├── CalorieScanModal.js
│   │   ├── AIFloatingButton.js
│   │   ├── UserTagInput.js
│   │   └── Story/
│   │       ├── StoryBar.js
│   │       └── StoryViewer.js
│   ├── contexts/             # React Context providers
│   │   ├── AuthContext.js
│   │   ├── NotificationContext.js
│   │   └── ThemeContext.js
│   ├── hooks/                # Custom React hooks
│   │   └── useStories.js
│   ├── navigation/           # Navigation configuration
│   │   └── AppNavigator.js
│   ├── screens/              # Screen components
│   │   ├── HomeScreen.js
│   │   ├── ProfileScreen.js
│   │   ├── UploadScreen.js
│   │   ├── SearchScreen.js
│   │   ├── NotificationsScreen.js
│   │   ├── SettingsScreen.js
│   │   ├── BookmarksScreen.js
│   │   ├── LoginScreen.js
│   │   ├── AdminScreen.js
│   │   └── ...
│   ├── services/             # API & Business services
│   │   ├── ApiService.js
│   │   ├── api.js
│   │   ├── NotificationService.js
│   │   └── AuthService.js
│   ├── utils/                # Utility functions
│   │   └── videoUtils.js
│   └── config/               # App configuration
├── assets/                   # Static assets
│   ├── icon.png
│   ├── splash-icon.png
│   └── adaptive-icon.png
├── App.js                    # Root component
├── app.json                  # Expo configuration
├── package.json              # Dependencies
└── tailwind.config.js        # TailwindCSS config
```

## 🛠️ Teknologi yang Digunakan

### Backend Technologies

| Teknologi | Versi | Penggunaan |
|-----------|-------|------------|
| **Laravel** | 11.31 | PHP Framework |
| **PHP** | 8.2+ | Server-side language |
| **Filament** | 3.0 | Admin Panel |
| **Laravel Sanctum** | 4.0 | API Authentication |
| **AWS S3** | 3.0 | Media storage |
| **SQLite/MySQL** | - | Database |
| **Vite** | 6.0 | Asset bundling |
| **TailwindCSS** | 3.4 | CSS Framework (Admin) |

### Mobile Technologies

| Teknologi | Versi | Penggunaan |
|-----------|-------|------------|
| **React Native** | 0.81.5 | Mobile Framework |
| **Expo** | 54.0 | Development platform |
| **React** | 19.1.0 | UI Library |
| **React Navigation** | 7.x | Navigation |
| **Expo Video** | 1.2.5 | Video playback |
| **Expo Camera** | 17.0.9 | Camera access |
| **Axios** | 1.13.2 | HTTP client |
| **NativeWind** | 2.0 | TailwindCSS for RN |
| **AsyncStorage** | 2.2.0 | Local storage |
| **Expo Notifications** | 0.32.13 | Push notifications |

## 📡 API Documentation

### Base URL

```
Development: http://localhost:8000/api
Production: https://api.yourdomain.com/api
```

### Authentication

Aplikasi menggunakan **Laravel Sanctum** untuk autentikasi berbasis token.

#### Login
```http
POST /login
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "password"
}

Response:
{
  "token": "1|abc123...",
  "user": {
    "id": 1,
    "name": "John Doe",
    "email": "user@example.com",
    ...
  }
}
```

#### Register
```http
POST /register
Content-Type: application/json

{
  "name": "John Doe",
  "email": "user@example.com",
  "password": "password",
  "password_confirmation": "password"
}
```

### Authenticated Requests

Semua request yang memerlukan autentikasi harus menyertakan token:

```http
Authorization: Bearer {token}
```

### Main Endpoints

#### Videos
- `GET /videos` - Get video feed
- `POST /videos` - Upload video
- `GET /videos/{id}` - Get video detail
- `DELETE /videos/{id}` - Delete video
- `GET /videos/trending` - Get trending videos

#### Stories
- `GET /stories` - Get active stories
- `POST /stories` - Create story
- `DELETE /stories/{id}` - Delete story
- `GET /highlights` - Get highlights
- `POST /highlights` - Create highlight

#### Social
- `POST /videos/{id}/like` - Like video
- `DELETE /videos/{id}/unlike` - Unlike video
- `POST /videos/{id}/comment` - Comment on video
- `GET /videos/{id}/comments` - Get comments
- `POST /users/{id}/follow` - Follow user
- `DELETE /users/{id}/unfollow` - Unfollow user

#### User
- `GET /user` - Get current user
- `PUT /user/profile` - Update profile
- `GET /user/videos` - Get user's videos
- `GET /user/bookmarks` - Get bookmarks
- `POST /bookmarks/{id}` - Add bookmark

#### Search
- `GET /search?q={query}&type={type}` - Search (videos, users, tags)

#### AI
- `POST /ai/scan` - Scan food for calorie estimation

Untuk dokumentasi API lengkap, jalankan backend dan akses:
`http://localhost:8000/api/documentation` (jika sudah setup)

## 🌟 Fitur Unggulan

### 1. AI Calorie Scanner
Fitur revolusioner yang memungkinkan pengguna untuk:
- Ambil foto makanan menggunakan kamera
- AI menganalisis dan mengestimasi kalori
- Mendapatkan informasi nutrisi detail
- Menyimpan riwayat scan

### 2. Stories & Highlights
Mirip dengan Instagram Stories:
- Upload foto/video yang hilang dalam 24 jam
- Lihat stories dari pengguna yang diikuti
- Simpan stories terbaik sebagai Highlights
- Reaction dan reply pada stories

### 3. Video Feed yang Optimal
- Infinite scroll dengan pagination
- Autoplay video saat di viewport
- Preload video berikutnya
- Smooth transitions
- Memory optimization

### 4. Content Moderation
Menjaga komunitas tetap aman:
- Report system untuk konten tidak pantas
- Block users yang mengganggu
- Admin moderation panel
- Automated content filtering

## 🧪 Testing

### Backend Testing

```bash
cd backend

# Run all tests
php artisan test

# Run specific test
php artisan test --filter=VideoTest

# Run with coverage
php artisan test --coverage
```

### Mobile Testing

```bash
cd mobile

# Run all tests
npm test

# Run with watch mode
npm run test:watch

# Run with coverage
npm run test:coverage

# Update snapshots
npm test -- -u
```

Testing framework yang digunakan:
- Backend: **PHPUnit**
- Mobile: **Jest** + **React Native Testing Library**

## 🚢 Deployment

### Backend Deployment

#### 1. Persiapan

```bash
# Set environment to production
APP_ENV=production
APP_DEBUG=false

# Optimize
php artisan config:cache
php artisan route:cache
php artisan view:cache
php artisan optimize

# Run migrations
php artisan migrate --force
```

#### 2. Server Requirements

- PHP 8.2+
- Composer
- Web Server (Apache/Nginx)
- MySQL/PostgreSQL
- SSL Certificate (untuk HTTPS)

#### 3. Recommended Platforms

- **AWS EC2** + RDS + S3
- **DigitalOcean** Droplet
- **Laravel Forge** (Managed)
- **Heroku** (dengan addons)

### Mobile Deployment

#### Build Android APK

```bash
cd mobile

# Build with EAS
eas build --platform android

# Build locally
expo run:android --variant release
```

#### Build iOS

```bash
cd mobile

# Build with EAS (requires Apple Developer Account)
eas build --platform ios

# Build locally (Mac only)
expo run:ios --configuration Release
```

#### Submit to Stores

```bash
# Submit to Google Play
eas submit --platform android

# Submit to App Store
eas submit --platform ios
```

**Catatan**:
- Perlu Apple Developer Account ($99/tahun) untuk iOS
- Perlu Google Play Developer Account ($25 one-time) untuk Android
- Update versi di `app.json` sebelum build
- Test di TestFlight (iOS) atau Internal Testing (Android) sebelum production

## 🤝 Kontribusi

Kontribusi sangat diterima! Ikuti langkah berikut:

1. Fork repository
2. Buat branch fitur (`git checkout -b feature/AmazingFeature`)
3. Commit perubahan (`git commit -m 'Add some AmazingFeature'`)
4. Push ke branch (`git push origin feature/AmazingFeature`)
5. Buat Pull Request

### Coding Standards

- **Backend**: Follow PSR-12 coding standards
- **Mobile**: Follow Airbnb JavaScript Style Guide
- Gunakan ESLint/Prettier untuk formatting
- Write meaningful commit messages
- Add tests untuk fitur baru

## 📝 Lisensi

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👥 Tim Pengembang

- **Backend Developer**: [Your Name]
- **Mobile Developer**: [Your Name]
- **UI/UX Designer**: [Your Name]

## 📞 Kontak & Support

- **Website**: https://cofre.app
- **Email**: support@cofre.app
- **GitHub Issues**: [Report bugs here](https://github.com/yourusername/covre/issues)

## 🙏 Acknowledgments

- Laravel Framework
- React Native & Expo Team
- Filament Admin Panel
- AWS S3
- OpenAI untuk AI features
- Semua contributors dan komunitas open source

---

**Happy Cooking! 👨‍🍳👩‍🍳**

Made with ❤️ by Cofre Team
