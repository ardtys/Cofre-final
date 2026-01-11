@echo off
echo ========================================
echo COFRE MOBILE - BUILD PREVIEW APK
echo ========================================
echo.
echo Backend Status: ONLINE
echo Backend URL: https://backend-covre.fly.dev
echo.
echo This script will guide you through building preview APK
echo Estimated time: 30-40 minutes
echo.
pause

echo.
echo ========================================
echo STEP 1: Install EAS CLI
echo ========================================
echo.
echo Installing EAS CLI globally...
call npm install -g eas-cli
echo.
echo Verifying installation...
call eas --version
echo.
pause

echo.
echo ========================================
echo STEP 2: Navigate to Mobile Directory
echo ========================================
echo.
cd /d "%~dp0mobile"
echo Current directory: %CD%
echo.
pause

echo.
echo ========================================
echo STEP 3: Login to EAS
echo ========================================
echo.
echo Opening EAS login...
echo You will be prompted to login via browser or terminal
echo.
call eas login
echo.
pause

echo.
echo ========================================
echo STEP 4: Initialize EAS Project
echo ========================================
echo.
echo This creates project ID (only needed once)
echo.
call eas init
echo.
pause

echo.
echo ========================================
echo STEP 5: Build Preview APK
echo ========================================
echo.
echo Starting build process...
echo This will take 20-40 minutes
echo You can close this window - build continues on EAS servers
echo.
echo Build command:
echo eas build --profile preview --platform android
echo.
pause

call eas build --profile preview --platform android

echo.
echo ========================================
echo BUILD PROCESS STARTED!
echo ========================================
echo.
echo Check progress at: https://expo.dev
echo.
echo When build completes:
echo 1. Download APK from link provided
echo 2. Install on Android device
echo 3. Test the app
echo.
echo Build typically takes 20-40 minutes
echo.
pause
