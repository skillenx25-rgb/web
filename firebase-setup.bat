@echo off
echo Firebase Setup for SkillenX
echo ==========================

echo.
echo Step 1: Login to Firebase
echo Please run: firebase login
echo This will open a browser window for authentication
echo.
pause

echo.
echo Step 2: Initialize Firebase Project
echo Please run: firebase init
echo Select: Firestore, Storage, and Hosting
echo.
pause

echo.
echo Step 3: Deploy Security Rules
echo Please run: firebase deploy --only firestore:rules
echo Please run: firebase deploy --only storage:rules
echo.
pause

echo.
echo Step 4: Test with Emulators
echo Please run: firebase emulators:start --only firestore,storage
echo.
pause

echo Setup complete!
pause
