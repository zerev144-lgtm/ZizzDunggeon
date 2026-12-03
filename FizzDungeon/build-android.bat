@echo off
call npm install
if not exist android call npx cap add android
node scripts\patch-android.js
call npx cap sync android
cd android
call gradlew.bat assembleDebug
cd ..
echo.
echo Done: android\app\build\outputs\apk\debug\app-debug.apk
pause
