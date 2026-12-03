#!/bin/sh
set -e
npm install
[ -d android ] || npx cap add android
node scripts/patch-android.js
npx cap sync android
(cd android && chmod +x gradlew && ./gradlew assembleDebug)
echo "APK: android/app/build/outputs/apk/debug/app-debug.apk"
