#!/usr/bin/env bash
# Permission messages Apple requires, build number, app-bound domain, and the privacy manifest (no tracking).
set -euo pipefail
P=ios/App/App/Info.plist
pb() { /usr/libexec/PlistBuddy -c "$1" "$P" 2>/dev/null || true; }
pb "Delete :NSCameraUsageDescription"; pb "Add :NSCameraUsageDescription string AnReceipt uses the camera to take photos of your receipts so it can read them and give you points."
pb "Delete :NSPhotoLibraryUsageDescription"; pb "Add :NSPhotoLibraryUsageDescription string AnReceipt lets you choose a receipt photo from your library to scan."
pb "Delete :NSPhotoLibraryAddUsageDescription"; pb "Add :NSPhotoLibraryAddUsageDescription string AnReceipt does not save photos to your library."
pb "Delete :ITSAppUsesNonExemptEncryption"; pb "Add :ITSAppUsesNonExemptEncryption bool false"
pb "Delete :WKAppBoundDomains"; pb "Add :WKAppBoundDomains array"; pb "Add :WKAppBoundDomains:0 string anreceipt.pages.dev"
pb "Set :CFBundleShortVersionString 1.0.${BUILD_NUMBER:-1}"; pb "Set :CFBundleVersion ${BUILD_NUMBER:-1}"
pb "Set :CFBundleDisplayName AnReceipt"
# privacy manifest, added to the Xcode project as a bundled resource
cp resources/PrivacyInfo.xcprivacy ios/App/App/PrivacyInfo.xcprivacy
gem list -i xcodeproj >/dev/null 2>&1 || gem install xcodeproj --no-document --user-install
ruby -e '
  Gem.paths = { "GEM_PATH" => [Gem.user_dir, *Gem.path].join(":") }
  require "xcodeproj"
  p = Xcodeproj::Project.open("ios/App/App.xcodeproj")
  t = p.targets.find { |x| x.name == "App" }
  g = p.main_group["App"]
  unless g.files.any? { |f| f.path == "PrivacyInfo.xcprivacy" }
    ref = g.new_file("PrivacyInfo.xcprivacy")
    t.resources_build_phase.add_file_reference(ref)
  end
  t.build_configurations.each do |c|
    c.build_settings["PRODUCT_BUNDLE_IDENTIFIER"] = "com.anrewax.anreceipt"
    c.build_settings["DEVELOPMENT_TEAM"] = ENV["TEAM_ID"].to_s
    c.build_settings["CODE_SIGN_STYLE"] = "Automatic"
  end
  p.save
'
