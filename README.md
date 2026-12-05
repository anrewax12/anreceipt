# AnReceipt mobile apps

The Android and iPhone apps for AnReceipt. They open the live app at https://anreceipt.pages.dev/app, so any change deployed to the website shows up in the apps right away, with no new release needed.

## Android
Every push to `main` builds a test APK. Open **Actions → Android app → latest run → Artifacts**, download `AnReceipt-android-N`, unzip, and install `AnReceipt-test.apk` on an Android phone (allow "install unknown apps" when asked).

For the Google Play Store you need a signed release. Add these repository secrets and the workflow also builds `AnReceipt-release.apk` and `app-release.aab`:
`ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`.
Keep the keystore file and passwords somewhere safe. Google Play needs the same key for every future update.

## iPhone (TestFlight)
Needs an Apple Developer Program membership (US$99/year).
1. In App Store Connect, create the app with bundle ID `com.anrewax.anreceipt`.
2. In App Store Connect → Users and Access → Integrations → App Store Connect API, create a key with **App Manager** access. Download the `.p8` file (you can only download it once).
3. Add these repository secrets: `APPLE_TEAM_ID`, `APPSTORE_KEY_ID`, `APPSTORE_ISSUER_ID`, `APPSTORE_KEY_P8` (paste the whole contents of the .p8 file).
4. Run **Actions → iOS app to TestFlight → Run workflow**. About 15 minutes later the build appears in TestFlight.

Never commit keys, passwords or keystores to this repository.
