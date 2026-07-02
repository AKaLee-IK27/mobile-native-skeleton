# Android Skeleton

A minimal Android Jetpack Compose project demonstrating Clean Architecture, Hilt DI, Room persistence, and offline-first best practices.

## Structure

```
app/src/main/java/com/example/mobilenativeskeleton/
├── data/                 # Repository implementations and data sources
│   ├── local/            # Room database, DAOs
│   └── remote/           # Retrofit/OkHttp network sources
├── di/                   # Hilt modules
├── domain/               # Models, UseCases, Repository interfaces
│   ├── model/
│   ├── repository/
│   └── usecase/
└── ui/                   # Compose screens, ViewModels, theme
    ├── screens/
    ├── theme/
    └── viewmodel/
```

## Build

```bash
cd android
./gradlew assembleDebug
```

## Test

```bash
./gradlew test
```

## Conventions

- minSdk 26, targetSdk 34
- Kotlin 2.0
- Jetpack Compose with Material3
- MVVM with `ViewModel` + `StateFlow`
- Hilt for dependency injection
- Room for local persistence
- Retrofit for networking
- Coil for image loading
- Coroutines + Flow for async work
- Offline-first: remote fetch falls back to local cache
