#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"

echo "==> iOS verification"
cd "$ROOT/ios"
xcodegen generate
xcodebuild -project MobileNativeSkeleton.xcodeproj -scheme MobileNativeSkeleton -destination 'platform=iOS Simulator,name=iPhone 17' build
xcodebuild -project MobileNativeSkeleton.xcodeproj -scheme MobileNativeSkeleton -destination 'platform=iOS Simulator,name=iPhone 17' test

echo ""
echo "==> Android verification"
cd "$ROOT/android"
./gradlew assembleDebug
./gradlew test

echo ""
echo "All checks passed."
