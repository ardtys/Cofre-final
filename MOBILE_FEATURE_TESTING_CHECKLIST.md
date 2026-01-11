# 📱 MOBILE APP FEATURE TESTING CHECKLIST
**App:** Cofre - Culinary Recipe Video Sharing
**Backend:** https://backend-covre.fly.dev
**Testing Date:** Pre-Production Build
**Platform:** Android (Primary)

---

## 🔐 1. AUTHENTICATION & AUTHORIZATION

### Registration
- [ ] User dapat register dengan email & password
- [ ] Validasi email format
- [ ] Validasi password strength
- [ ] Error handling untuk duplicate email
- [ ] Loading state selama registration
- [ ] Redirect ke home setelah berhasil register
- [ ] Push notification token terdaftar

### Login
- [ ] User dapat login dengan credentials yang benar
- [ ] Error message untuk credentials salah
- [ ] Loading state selama login
- [ ] Token tersimpan di secure storage
- [ ] Auto-login saat app dibuka kembali
- [ ] Push notification token terdaftar setelah login

### Logout
- [ ] User dapat logout
- [ ] Token terhapus dari storage
- [ ] Redirect ke login screen
- [ ] Push notification token dihapus
- [ ] App state ter-reset

---

## 🎥 2. VIDEO FEED (HOME SCREEN)

### Video Playback
- [ ] Video auto-play saat scroll
- [ ] Video pause saat swipe ke video lain
- [ ] Swipe up/down untuk next/previous video
- [ ] Video sound controls
- [ ] Video progress indicator
- [ ] Fullscreen video display
- [ ] Handle slow network (loading indicator)
- [ ] Handle video load errors

### Video Interactions
- [ ] Like button toggle (heart animation)
- [ ] Like count update real-time
- [ ] Comment button (open comment modal)
- [ ] Comment count display
- [ ] Bookmark button toggle
- [ ] Share button (open share modal)
- [ ] View count tracking
- [ ] Video creator profile link

### Video Information
- [ ] Recipe name display
- [ ] Creator username & avatar
- [ ] Recipe description/caption
- [ ] Ingredients list
- [ ] Cooking steps
- [ ] Price information
- [ ] Servings count
- [ ] Budget category badge
- [ ] Time category (breakfast/lunch/dinner)
- [ ] Location tag
- [ ] Tagged users display

### Feed Features
- [ ] Infinite scroll (pagination)
- [ ] Pull to refresh
- [ ] Following feed tab (jika ada)
- [ ] For You feed
- [ ] No internet fallback

---

## 📤 3. VIDEO UPLOAD

### Video Selection
- [ ] Pilih video dari gallery
- [ ] Video preview sebelum upload
- [ ] Video duration validation
- [ ] File size validation
- [ ] Thumbnail auto-generation
- [ ] Custom thumbnail selection

### Recipe Information
- [ ] Input recipe name (required)
- [ ] Input ingredients (text area)
- [ ] Input cooking steps (text area)
- [ ] Input price (numeric)
- [ ] Input servings count
- [ ] Select budget category
- [ ] Select time category (multiple)
- [ ] Add location tag
- [ ] Tag users dalam video
- [ ] Select/create playlist

### AI Food Scanning
- [ ] Camera modal untuk scan makanan
- [ ] Capture photo
- [ ] Upload photo ke AI
- [ ] Display calorie results
- [ ] Display nutritional info
- [ ] Apply results to recipe form

### Upload Process
- [ ] Upload progress indicator (%)
- [ ] Upload success message
- [ ] Upload error handling
- [ ] Cancel upload functionality
- [ ] Redirect after successful upload
- [ ] Video appears in profile

---

## 📖 4. STORIES

### Story Creation
- [ ] Open camera untuk story
- [ ] Capture photo/video
- [ ] Story editor (text, stickers)
- [ ] Story preview before posting
- [ ] Upload story
- [ ] Story appears in story bar
- [ ] 24-hour expiration

### Story Viewing
- [ ] Story bar di home screen
- [ ] Tap story untuk view
- [ ] Story viewer dengan progress bars
- [ ] Swipe untuk next story
- [ ] Tap left/right untuk previous/next
- [ ] View count display
- [ ] Auto-advance ke next user's story
- [ ] Close story viewer

### Story Management
- [ ] View my stories
- [ ] Delete my story
- [ ] Story view analytics
- [ ] Report inappropriate story

---

## 💬 5. COMMENTS

### View Comments
- [ ] Open comment modal
- [ ] Load comments (pagination)
- [ ] Display commenter info (avatar, username)
- [ ] Display timestamp
- [ ] Pull to refresh comments

### Add Comment
- [ ] Type comment
- [ ] Post comment
- [ ] Comment appears immediately
- [ ] Character limit validation
- [ ] Tag users in comment

### Manage Comments
- [ ] Delete own comment
- [ ] Report inappropriate comment
- [ ] Like comment (jika fitur ada)

---

## 🔍 6. SEARCH & DISCOVERY

### Search Functionality
- [ ] Search users
- [ ] Search videos
- [ ] Search results display
- [ ] Recent searches
- [ ] Clear recent searches
- [ ] Trending searches display

### Discovery
- [ ] Recommended accounts
- [ ] Suggested users
- [ ] Trending videos (jika ada)
- [ ] Category browsing (jika ada)

---

## 🔖 7. BOOKMARKS

### Bookmark Management
- [ ] View bookmarked videos
- [ ] Grid layout display
- [ ] Tap video untuk play
- [ ] Remove bookmark
- [ ] Empty state jika no bookmarks
- [ ] Pull to refresh

---

## 👤 8. PROFILE (OWN PROFILE)

### Profile Display
- [ ] Avatar display
- [ ] Username display
- [ ] Bio display
- [ ] Website link (clickable)
- [ ] Follower count
- [ ] Following count
- [ ] Video count
- [ ] Likes count (total)
- [ ] UMKM badge (jika verified)
- [ ] Badge visibility toggle

### Profile Tabs
- [ ] **Posts tab:** Grid video saya
- [ ] **Reposts tab:** Video yang di-repost
- [ ] **Tagged tab:** Video saya di-tag
- [ ] **Playlists tab:** Playlist saya

### Edit Profile
- [ ] Upload/change avatar
- [ ] Edit username
- [ ] Edit bio
- [ ] Edit website
- [ ] Save changes
- [ ] Changes reflected immediately

### My Videos
- [ ] View my uploaded videos
- [ ] Delete video
- [ ] Video stats (views, likes)
- [ ] Edit video info (jika ada)

---

## 👥 9. OTHER USER PROFILE

### View Profile
- [ ] Display user info
- [ ] Display user stats
- [ ] Display user videos
- [ ] Display user playlists
- [ ] Badge display

### Interactions
- [ ] Follow/unfollow button
- [ ] Follow count updates
- [ ] Block user
- [ ] Report user
- [ ] Share profile

---

## 🔔 10. NOTIFICATIONS

### Notification Types
- [ ] Like notification
- [ ] Comment notification
- [ ] Follow notification
- [ ] Tag notification
- [ ] Badge approval notification
- [ ] Mention notification

### Notification Management
- [ ] View all notifications
- [ ] Mark as read (single)
- [ ] Mark all as read
- [ ] Notification badge count
- [ ] Tap notification -> navigate to content
- [ ] Pull to refresh

### Push Notifications
- [ ] Receive push when app closed
- [ ] Receive push when app background
- [ ] Notification sound/vibration
- [ ] Tap push -> open app & navigate
- [ ] Push notification settings

---

## 🏷️ 11. USER TAGGING

### Tag in Video
- [ ] Search users untuk tag
- [ ] Select multiple users
- [ ] Tag users dalam video
- [ ] Tagged users receive notification
- [ ] Tagged users display in video

### Tag Approval
- [ ] View pending tag requests
- [ ] Approve tag
- [ ] Reject tag
- [ ] Remove existing tag
- [ ] View videos I'm tagged in

---

## 📂 12. PLAYLISTS

### Create Playlist
- [ ] Create new playlist
- [ ] Input playlist name
- [ ] Input description
- [ ] Set privacy (public/private)

### Manage Playlist
- [ ] View playlist details
- [ ] Edit playlist info
- [ ] Delete playlist
- [ ] Add video to playlist
- [ ] Remove video from playlist
- [ ] Reorder videos (jika ada)

### View Playlist
- [ ] View playlist videos
- [ ] Play videos from playlist
- [ ] Share playlist

---

## 🎭 13. SOCIAL INTERACTIONS

### Follow System
- [ ] Follow user
- [ ] Unfollow user
- [ ] View followers list
- [ ] View following list
- [ ] Follower/following count

### Sharing
- [ ] Share video (external)
- [ ] Share to friend (internal)
- [ ] Copy link
- [ ] Share via social media

### Reactions
- [ ] Like video
- [ ] Unlike video
- [ ] Repost video
- [ ] Undo repost
- [ ] Not interested (hide content)

### Blocking & Reporting
- [ ] Block user
- [ ] Unblock user
- [ ] View blocked users list
- [ ] Report video
- [ ] Report story
- [ ] Report comment
- [ ] Report user

---

## ⚙️ 14. SETTINGS

### Account Settings
- [ ] Account privacy toggle (public/private)
- [ ] Change password
- [ ] Delete account
- [ ] Logout

### Notification Settings
- [ ] Toggle like notifications
- [ ] Toggle comment notifications
- [ ] Toggle follow notifications
- [ ] Toggle tag notifications
- [ ] Toggle mention notifications

### Privacy Settings
- [ ] Private account toggle
- [ ] Who can tag me
- [ ] Who can comment
- [ ] Who can message (jika ada)

### App Settings
- [ ] Language selection
- [ ] Theme settings
- [ ] Data management
- [ ] Clear cache
- [ ] Storage info

### Theme Settings
- [ ] Light theme
- [ ] Dark theme
- [ ] System default theme
- [ ] Theme persists after restart

---

## 🎖️ 15. UMKM BADGE SYSTEM

### Badge Application
- [ ] Apply for UMKM badge
- [ ] Input business name
- [ ] Input business description
- [ ] Input business address
- [ ] Input business phone
- [ ] Submit application
- [ ] View application status

### Badge Management
- [ ] View badge status (pending/approved/rejected)
- [ ] Re-apply after rejection
- [ ] Toggle badge visibility
- [ ] Badge appears on profile
- [ ] Badge appears on videos

---

## 🤖 16. AI FEATURES

### Food Scanning
- [ ] Open AI scanner
- [ ] Capture food image
- [ ] Upload to AI
- [ ] Receive calorie info
- [ ] Receive nutritional analysis
- [ ] View analysis results
- [ ] Apply to recipe

---

## 👨‍💼 17. ADMIN FEATURES

### Admin Dashboard
- [ ] Access admin panel (jika user is admin)
- [ ] View platform statistics
- [ ] User count
- [ ] Video count
- [ ] Total views
- [ ] Total likes

---

## 🌐 18. NETWORK & ERROR HANDLING

### Network Conditions
- [ ] App works on WiFi
- [ ] App works on mobile data
- [ ] Graceful degradation on slow network
- [ ] Offline mode message
- [ ] Retry failed requests
- [ ] Network error messages

### Error Handling
- [ ] API error messages
- [ ] 404 error handling
- [ ] 500 error handling
- [ ] Timeout error handling
- [ ] Invalid token (401) -> logout
- [ ] File upload errors
- [ ] Validation errors display

---

## 📱 19. APP PERFORMANCE

### Loading & Performance
- [ ] App startup speed
- [ ] Video load speed
- [ ] Image load speed
- [ ] Smooth scrolling
- [ ] No lag during navigation
- [ ] Memory usage reasonable
- [ ] Battery usage reasonable

### Caching
- [ ] Video caching
- [ ] Image caching
- [ ] Data caching
- [ ] Cache invalidation

---

## 🔗 20. DEEP LINKING

### Deep Link Support
- [ ] Open video via link (cofre://video/:id)
- [ ] Open profile via link
- [ ] Open from push notification
- [ ] Open from share link
- [ ] Handle invalid deep links

---

## 📲 21. APP LIFECYCLE

### App States
- [ ] App resume from background
- [ ] App resume from killed state
- [ ] Data persists after restart
- [ ] Auth persists after restart
- [ ] Handle app interruptions (call, etc.)

---

## 🛡️ 22. SECURITY

### Authentication Security
- [ ] Token stored securely (expo-secure-store)
- [ ] Password tidak visible saat input
- [ ] Logout on token expiry
- [ ] No sensitive data in logs

### API Security
- [ ] HTTPS connection (production)
- [ ] Bearer token authentication
- [ ] No hardcoded credentials
- [ ] Secure file uploads

---

## 🎨 23. UI/UX

### Visual Design
- [ ] Icons display correctly
- [ ] Images tidak distorted
- [ ] Text readable (font size)
- [ ] Consistent color scheme
- [ ] Loading indicators
- [ ] Empty states
- [ ] Error states

### Navigation
- [ ] Bottom tab navigation works
- [ ] Back navigation works
- [ ] Modal close buttons work
- [ ] Swipe gestures work
- [ ] Navigation animations smooth

### Accessibility
- [ ] Touch targets adequate size
- [ ] Contrast ratio sufficient
- [ ] Font scaling (jika supported)

---

## 🧪 24. EDGE CASES

### Data Edge Cases
- [ ] Empty feed (no videos)
- [ ] No followers/following
- [ ] No notifications
- [ ] No search results
- [ ] Video with no comments
- [ ] Video with long description
- [ ] Username with special chars
- [ ] Very long recipe name

### User Actions
- [ ] Rapid tapping buttons
- [ ] Double tap like button
- [ ] Scroll during video upload
- [ ] Navigate away during upload
- [ ] Kill app during upload
- [ ] Low storage space
- [ ] Permissions denied (camera/library)

---

## ✅ PRE-COMPILATION REQUIREMENTS

### Environment Setup
- [ ] .env.production file created dengan backend URL
- [ ] API_CONFIG.BASE_URL mengarah ke fly.io
- [ ] Push notification configured
- [ ] Deep linking configured
- [ ] App icons & splash screen ready

### Build Configuration
- [ ] eas.json configured
- [ ] app.json metadata complete
- [ ] Android package name correct (com.cofre.app)
- [ ] Version code & name set
- [ ] Permissions declared

### Pre-Build Testing
- [ ] Test dengan production API URL
- [ ] All critical features working
- [ ] No console errors
- [ ] No crashes on common flows
- [ ] Performance acceptable

### Assets & Resources
- [ ] App icon (1024x1024)
- [ ] Adaptive icon (Android)
- [ ] Splash screen
- [ ] Privacy policy URL (jika ada)
- [ ] Terms of service URL (jika ada)

---

## 📊 TESTING PRIORITY LEVELS

### 🔴 CRITICAL (Must Work)
- Authentication (login/register/logout)
- Video feed & playback
- Video upload
- Basic interactions (like, comment, follow)
- Profile view
- Network error handling

### 🟡 HIGH (Should Work)
- Stories
- Bookmarks
- Search
- Notifications
- User tagging
- Playlists
- Settings

### 🟢 MEDIUM (Nice to Have)
- AI food scanning
- Badge application
- Admin features
- Advanced settings
- Theme customization

---

## 📝 TESTING NOTES

**Testing Environment:**
- Device: [Device Name]
- OS Version: [Android Version]
- Network: WiFi / Mobile Data
- Backend: https://backend-covre.fly.dev

**Critical Issues Found:**
- [ ] Issue 1: [Description]
- [ ] Issue 2: [Description]

**Non-Critical Issues:**
- [ ] Issue 1: [Description]
- [ ] Issue 2: [Description]

**Performance Notes:**
- Video load time: [Time]
- App startup time: [Time]
- Memory usage: [MB]

---

## 🚀 READY FOR COMPILATION?

Sebelum compile, pastikan:
- [ ] **Backend connection verified** ✅
- [ ] **All critical features tested** ✅
- [ ] **No major bugs** ✅
- [ ] **Performance acceptable** ✅
- [ ] **Build configuration complete** ✅

**Status:** ⏳ Testing In Progress

---

**Last Updated:** 2025-12-24
**Tested By:** [Your Name]
**Build Version:** 1.0.0
