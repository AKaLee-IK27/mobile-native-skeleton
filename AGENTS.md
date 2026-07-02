---
name: MobileNativeSkeleton
---

# MobileNativeSkeleton Agent Guide

This repo contains two independent native skeleton projects:

- `ios/` — Swift + SwiftUI (Clean Architecture, offline-first)
- `android/` — Kotlin + Jetpack Compose (Clean Architecture, Hilt, Room, offline-first)

## Scope

- iOS work loads the `ios-native` skill and uses `ios-*` agents.
- Android work loads the `android-native` skill and uses `android-*` agents.
- No cross-platform coordination; treat the platforms as separate codebases.
- No new languages, runtimes, or cross-platform frameworks without explicit approval.

## Startup routine

1. Run `bash init.sh` to verify both skeleton projects build and test.
2. Read `feature_list.json` to see the active feature.
3. Read `progress.md` to understand where the last session stopped.

## Architecture invariants

- Keep Presentation → Domain → Data layers separate.
- ViewModels/UseCases are the only place for screen-level business logic.
- Repositories abstract local and remote data sources.
- Offline-first: remote fetch falls back to local cache.
- No business logic in Activities, Fragments, or SwiftUI view bodies.

## Verification commands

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

## Definition of done

Before claiming a task complete:

1. The relevant verification command(s) passed.
2. New/changed domain logic has unit tests.
3. UI changes were checked on a simulator/emulator or documented why not.
4. `feature_list.json` and `progress.md` are updated.
5. No new dependencies were added without approval.

## Agent routing

| Task | Agent | Skill |
|---|---|---|
| Explore iOS code | `ios-scout` | `ios-native` |
| Review iOS code | `ios-reviewer` | `ios-native` |
| Plan iOS feature | `ios-planner` | `ios-native` |
| Implement iOS feature | `ios-worker` | `ios-native` |
| Explore Android code | `android-scout` | `android-native` |
| Review Android code | `android-reviewer` | `android-native` |
| Plan Android feature | `android-planner` | `android-native` |
| Implement Android feature | `android-worker` | `android-native` |

## End of session

Update `progress.md` with:

- What was done
- What is blocked
- Next concrete step
- Verification evidence (commands + results)
