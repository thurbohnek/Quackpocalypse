# Quackpocalypse store apps

Capacitor 8 wrapper for Google Play (and later the App Store). The game (`../index.html`) is **built into the app**,
so it works offline. `scripts/prepare.sh` copies it in, swaps Google Fonts for the local copies in `fonts/`
and adds `native/app-shell.js` (Android back button). The game file itself is not changed.

| | |
|---|---|
| App id / bundle id | `app.grane.quackpocalypse` (Android and iPhone) |
| Name under the icon | Quackpocalypse |
| Build | Actions → "Android app" (`.github/workflows/android-app.yml`) → Quackpocalypse.aab (Play) + .apk (phone) |
| Upload key | secret `QUACK_UPLOAD_KEY_PASSWORD`; the key itself is `.github/android/upload.jks.enc` (made on the first run) |
| Icons | `native/icon-1024.png` (App Store), `native/icon-512.png` (Google Play), `native/res/` (Android launcher) |

Temporary: copied from Stable Stack (stable-src). Will move to the shared studio kit when it is ready.
