#!/usr/bin/env bash
# Makes the native Android project for Quackpocalypse from scratch (GitHub Actions, ubuntu).
# Nothing under app/android or app/www is committed: this script regenerates it every time.
#   VERSION_CODE=1 VERSION_NAME=1.0 bash scripts/prepare.sh
# Copied and trimmed from stable-src/android-app/scripts/prepare.sh (Stable Stack). Replace with the
# studio kit when it is ready.
set -euo pipefail
cd "$(dirname "$0")/.."
VC=${VERSION_CODE:?set VERSION_CODE}
VN=${VERSION_NAME:?set VERSION_NAME}
PKG=app.grane.quackpocalypse
echo "Quackpocalypse Android: $VN ($VC), $PKG"

# 1. The game is built into the app: www/index.html = ../index.html with
#    - local fonts instead of Google Fonts (the app works offline and loads nothing from Google),
#    - app-shell.js (Android back button).
rm -rf www && mkdir -p www/fonts
cp ../index.html www/index.html
cp fonts/*.woff2 www/fonts/
node - <<'NODE'
const fs = require('fs');
const f = 'www/index.html';
let s = fs.readFileSync(f, 'utf8');
const css = fs.readFileSync('fonts/fonts.css', 'utf8');
const before = s.length;
s = s.replace(/<link rel="preconnect" href="https:\/\/fonts\.googleapis\.com">\s*/, '')
     .replace(/<link rel="stylesheet" href="https:\/\/fonts\.googleapis\.com\/css2[^"]*">/, '<style>\n' + css + '</style>');
if (s.length === before || /fonts\.googleapis/.test(s)) { console.error('Could not replace the Google Fonts link in index.html'); process.exit(1); }
let shell = fs.readFileSync('native/app-shell.js', 'utf8');
if (process.env.DEBUG_TOUCH) shell += "\n;if(window.Studio&&Studio.isDev()){['pointerdown','pointerup','click','touchstart'].forEach(function(t){window.addEventListener(t,function(e){var el=e.target;console.log('[touch] '+t+' '+Math.round(e.clientX||0)+','+Math.round(e.clientY||0)+' '+(el&&(el.id||el.className||el.tagName)))},true)});window.addEventListener('error',function(e){console.log('[err] '+e.message+' '+e.lineno)});console.log('[touch] vp '+innerWidth+'x'+innerHeight+' dpr '+devicePixelRatio);\n}";   // test builds only, and only when Studio.dev(true) is on
s = s.replace(/<\/body>/i, '<script>\n' + shell + '</script>\n</body>');
fs.writeFileSync(f, s);
console.log('www/index.html ready (' + s.length + ' bytes, local fonts, app shell)');
NODE
cp native/icon-512.png www/icon-512.png

# 1b. Optional native plugins (workflow inputs purchases / ads): RevenueCat and AdMob (+ Unity mediation).
#     The kit runtime in index.html finds them; everything stays off until studio_flags store_*/ads_* are on.
if [ -n "${WITH_PURCHASES:-}" ]; then echo "::notice::With purchases (RevenueCat)"; npm install --no-audit --no-fund @revenuecat/purchases-capacitor; fi
if [ -n "${WITH_ADS:-}" ]; then
  ADMOB_ANDROID_APP_ID=$(node -e 'console.log((require("../studio.config.json").admob||{}).androidAppId||"")'); export ADMOB_ANDROID_APP_ID
  [ -n "$ADMOB_ANDROID_APP_ID" ] || { echo "WITH_ADS needs admob.androidAppId in studio.config.json" >&2; exit 1; }
  echo "::notice::With AdMob ($ADMOB_ANDROID_APP_ID)"; npm install --no-audit --no-fund @capacitor-community/admob@^8
fi

# 2. Fresh native project.
rm -rf android
npx cap add android
npx cap sync android

APP=android/app
MAIN=$APP/src/main
# 3. Version (package id comes from capacitor.config.json).
sed -i -E "s/applicationId \"[^\"]+\"/applicationId \"$PKG\"/; s/versionCode [0-9]+/versionCode $VC/; s/versionName \"[^\"]+\"/versionName \"$VN\"/" $APP/build.gradle
grep -nE "applicationId|versionCode|versionName" $APP/build.gradle
grep -nE "targetSdk|compileSdk|minSdk" android/variables.gradle || true

# 4. Portrait on phones (Android 16 ignores the lock on screens >= 600 dp, so tablets may still turn).
sed -i -E 's#(<activity[^>]*android:name="\.MainActivity")#\1 android:screenOrientation="portrait"#' $MAIN/AndroidManifest.xml
# 4b. Vibration (navigator.vibrate needs this permission in the WebView).
grep -q "android.permission.VIBRATE" $MAIN/AndroidManifest.xml || \
  sed -i -E 's#(<application)#<uses-permission android:name="android.permission.VIBRATE" />\n    \1#' $MAIN/AndroidManifest.xml
grep -n "MainActivity\|uses-permission" $MAIN/AndroidManifest.xml

# 4c. AdMob app id, advertising id permission and Unity Ads mediation adapter.
if [ -n "${WITH_ADS:-}" ]; then
  perl -0pi -e 's#(\n\s*<activity)#\n        <meta-data android:name="com.google.android.gms.ads.APPLICATION_ID" android:value="$ENV{ADMOB_ANDROID_APP_ID}"/>$1#' $MAIN/AndroidManifest.xml
  grep -q "com.google.android.gms.permission.AD_ID" $MAIN/AndroidManifest.xml || sed -i -E 's#(<application)#<uses-permission android:name="com.google.android.gms.permission.AD_ID" />\n    \1#' $MAIN/AndroidManifest.xml
  UNITY_ADAPTER="${UNITY_ADAPTER:-4.+}"; export UNITY_ADAPTER
  perl -0pi -e 's#(\ndependencies \{)#$1\n    implementation "com.google.ads.mediation:unity:$ENV{UNITY_ADAPTER}"#' $APP/build.gradle
  echo "::notice::With Unity Ads mediation adapter ($UNITY_ADAPTER)"
  grep -n "APPLICATION_ID\|AD_ID" $MAIN/AndroidManifest.xml
fi

# 5. Full screen activity, icons, splash.
cp native/MainActivity.java $MAIN/java/app/grane/quackpocalypse/MainActivity.java
cp -r native/res/. $MAIN/res/
find $MAIN/res -name 'splash.png' -exec cp native/splash.png {} \;
echo "Android project ready"
