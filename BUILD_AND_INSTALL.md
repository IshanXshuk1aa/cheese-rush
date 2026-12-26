# CHEESE RUSH — Android Studio & APK Build Guide

- **App Name:** CHEESE RUSH
- **Package ID:** `com.cheeserush.game`
- **Version:** `1.0.0` (`versionCode 1`)
- **Min / Target SDK:** Android 7.0 (API 24) – Android 15 (API 35) — fully compatible with Android 10+
- **Offline:** 100% self-contained WebGL + Web Audio bundle (`www/index.html`) — zero external CDN or network calls.

## Prerequisites
1. **Node.js 18+** (`node -v`)
2. **Android Studio** (Ladybug or newer) with:
   - **Android SDK Platform 35**
   - **Android SDK Build-Tools 35**
   - **JDK 17** (bundled with Android Studio)

## 1. Install Capacitor Dependencies & Sync
```bash
npm install
npx cap sync android
```

## 2. Build the Debug APK (Immediate Installation)
### Option A — Android Studio
1. Open the `android/` folder in Android Studio (`npx cap open android`).
2. Wait for Gradle Sync to finish.
3. Click **Build → Build Bundle(s) / APK(s) → Build APK(s)**.
4. Output path:
   `android/app/build/outputs/apk/debug/app-debug.apk`

### Option B — Command Line (Gradle)
```bash
cd android
./gradlew assembleDebug
```
Output APK: `android/app/build/outputs/apk/debug/app-debug.apk`

## 3. Build a Signed Release APK
1. Generate a release keystore:
   ```bash
   keytool -genkey -v -keystore cheese-rush-release.jks -keyalg RSA -keysize 2048 -validity 10000 -alias cheese_rush_key
   ```
2. Copy `android/keystore.properties.example` to `android/keystore.properties` and enter your keystore passwords.
3. Build the signed release APK:
   ```bash
   cd android
   ./gradlew assembleRelease
   ```
Output APK: `android/app/build/outputs/apk/release/app-release.apk`

## 4. Install on an Android Phone
- **Via USB (ADB):**
  ```bash
  adb install -r android/app/build/outputs/apk/debug/app-debug.apk
  ```
- **Direct APK transfer:** Copy `app-debug.apk` to your phone, tap it in Files, and allow "Install unknown apps" when prompted.

## 5. On-Device Verification Checklist
- [ ] App icon and splash screen display properly on launch.
- [ ] Immersive full-screen mode hides status and navigation bars.
- [ ] Main menu 3D diorama animates smoothly in both portrait and landscape.
- [ ] Settings → Controls switches cleanly between **Normal Buttons** and **Virtual Joystick** without restart and persists across app restarts.
- [ ] Charge-and-release jump, left/right steering toggles, level completion, star ratings, and unlimited level unlocks persist offline.
- [ ] Enable **Airplane Mode**, relaunch the app, and confirm gameplay and audio work with zero network access.
- [ ] Press Android Back button (pauses in gameplay / closes modals / exits on main menu) and switch apps to verify auto-pause and audio suspend/resume.
