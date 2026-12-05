#!/usr/bin/env bash
# Adds camera permission and app settings to the generated Android project.
set -euo pipefail
M=android/app/src/main/AndroidManifest.xml
grep -q 'android.permission.CAMERA' "$M" || sed -i 's#<uses-permission android:name="android.permission.INTERNET" />#<uses-permission android:name="android.permission.INTERNET" />\n    <uses-permission android:name="android.permission.CAMERA" />\n    <uses-feature android:name="android.hardware.camera" android:required="false" />#' "$M"
# version from the CI run number
G=android/app/build.gradle
sed -i "s/versionCode [0-9]*/versionCode ${BUILD_NUMBER:-1}/; s/versionName \"[^\"]*\"/versionName \"1.0.${BUILD_NUMBER:-1}\"/" "$G"
