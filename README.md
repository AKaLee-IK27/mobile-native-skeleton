# MobileNativeSkeleton

A starter repo with two independent native mobile skeleton projects, plus a Pi agent harness (skills, agents, and project instructions).

## What's included

- `ios/` — SwiftUI iOS app with Clean Architecture, `@Observable` ViewModels, `URLSession`-ready networking, and XCTest/Swift Testing.
- `android/` — Jetpack Compose Android app with Clean Architecture, Hilt DI, Room persistence, Retrofit-ready networking, and JUnit tests.
- `AGENTS.md` — project harness for coding agents.
- `feature_list.json` — feature state.
- `progress.md` — session handoff log.
- `init.sh` — one-command verification for both platforms.

## Agent harness

The harness lives in:

- User skills: `~/.pi/agent/skills/ios-native/SKILL.md`, `~/.pi/agent/skills/android-native/SKILL.md`
- User agents: `~/.pi/agent/agents/ios-*.md`, `~/.pi/agent/agents/android-*.md`
- Project rules: `AGENTS.md`

## Quick start

```bash
bash init.sh
```

This generates the Xcode project, builds the iOS app, runs iOS unit tests, builds the Android app, and runs Android unit tests.

## Manual verification

iOS:

```bash
cd ios
xcodegen generate
xcodebuild -project MobileNativeSkeleton.xcodeproj -scheme MobileNativeSkeleton -destination 'platform=iOS Simulator,name=iPhone 17' build
xcodebuild -project MobileNativeSkeleton.xcodeproj -scheme MobileNativeSkeleton -destination 'platform=iOS Simulator,name=iPhone 17' test
```

Android:

```bash
cd android
./gradlew assembleDebug
./gradlew test
```

## Next steps

1. Replace the stub remote data sources with real `URLSession` / `Retrofit` calls.
2. Add proper error mapping and retry logic.
3. Add UI tests and snapshot tests.
4. Configure lint (SwiftLint/SwiftFormat, ktlint/detekt) and CI workflows.
