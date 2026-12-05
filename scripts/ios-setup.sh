#!/usr/bin/env bash
# Adds the camera/photo permission messages Apple requires, and sets the build number.
set -euo pipefail
P=ios/App/App/Info.plist
pb() { /usr/libexec/PlistBuddy -c "$1" "$P" 2>/dev/null || true; }
pb "Delete :NSCameraUsageDescription"; pb "Add :NSCameraUsageDescription string AnReceipt uses the camera to take photos of your receipts."
pb "Delete :NSPhotoLibraryUsageDescription"; pb "Add :NSPhotoLibraryUsageDescription string AnReceipt lets you pick a receipt photo from your gallery."
pb "Delete :ITSAppUsesNonExemptEncryption"; pb "Add :ITSAppUsesNonExemptEncryption bool false"
pb "Delete :WKAppBoundDomains"; pb "Add :WKAppBoundDomains array"; pb "Add :WKAppBoundDomains:0 string anreceipt.pages.dev"
pb "Set :CFBundleShortVersionString 1.0"; pb "Set :CFBundleVersion ${BUILD_NUMBER:-1}"
