@echo off
echo ========================================
echo   Cofre Mobile - Restart with Cache Clear
echo ========================================
echo.

cd mobile

echo 1. Stopping Metro bundler...
taskkill /F /IM node.exe 2>nul
timeout /t 2 >nul

echo 2. Clearing Metro cache...
rmdir /s /q node_modules\.cache 2>nul
del /q .expo\* 2>nul

echo 3. Starting Metro with reset cache...
echo.
echo Press Ctrl+C to stop when you're done
echo.

start /B npx expo start --clear

echo.
echo ========================================
echo   Metro bundler restarted!
echo ========================================
echo.
echo Next steps:
echo 1. Wait for Metro to finish loading
echo 2. Press 'a' for Android or 'i' for iOS
echo 3. Make sure Cloudflare WARP is DISABLED
echo 4. Make sure phone is on same WiFi: 192.168.1.x
echo.
pause
