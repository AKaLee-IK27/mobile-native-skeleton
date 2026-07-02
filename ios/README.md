# iOS Skeleton

A minimal SwiftUI iOS project demonstrating Clean Architecture and offline-first best practices.

## Structure

```
MobileNativeSkeleton/
├── App/                    # App entry point and composition root
├── Presentation/           # SwiftUI views and ViewModels
├── Domain/                 # Models, UseCases, Repository protocols
│   ├── Models/
│   ├── UseCases/
│   └── Repositories/
└── Data/                   # Repository implementations and data sources
    ├── Local/
    └── Remote/
```

## Build

Generate the Xcode project from `project.yml`:

```bash
cd ios
xcodegen generate
```

Open `MobileNativeSkeleton.xcodeproj` in Xcode or run:

```bash
xcodebuild -project MobileNativeSkeleton.xcodeproj -scheme MobileNativeSkeleton -destination 'platform=iOS Simulator,name=iPhone 16' build
```

## Test

```bash
xcodebuild -project MobileNativeSkeleton.xcodeproj -scheme MobileNativeSkeleton -destination 'platform=iOS Simulator,name=iPhone 16' test
```

## Conventions

- iOS 17+ deployment target
- Swift 6
- `@Observable` for ViewModel state
- `async/await` for concurrency
- Protocol-based repositories with injected dependencies
- Offline-first: remote fetch falls back to local cache
