#!/usr/bin/env bash
# Requiere: Node 18+, JDK 17+, Android Studio (o Android SDK con ANDROID_HOME).
set -euo pipefail
cd "$(dirname "$0")/.."
npm install
[ -d android ] || npx cap add android
npm run assets
npx cap sync android
cd android && ./gradlew assembleDebug
echo "APK: android/app/build/outputs/apk/debug/app-debug.apk"
