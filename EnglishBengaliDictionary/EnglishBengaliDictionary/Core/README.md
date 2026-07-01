# Reusable iOS Boilerplate (`Core/`)

This folder contains a reusable SwiftUI boilerplate you can copy into any new iPhone app project.

## What's Included

| Module | Purpose |
|--------|---------|
| `AppConfiguration.swift` | Central app metadata and settings |
| `ViewModels/BaseViewModel.swift` | Base class with loading/error state |
| `Navigation/AppRouter.swift` | Type-safe `NavigationStack` routing |
| `Theme/AppTheme.swift` | Colors, typography, spacing, radius |
| `Components/` | Search bar, loading, error, empty state, card |
| `Extensions/` | Common `View` and `String` helpers |
| `Services/DataService.swift` | Generic JSON bundle loader |

## Reusing in a New App

1. Copy the entire `Core/` folder into your new Xcode project.
2. Update `AppConfiguration.swift` with your app name and settings.
3. Add new destinations to `AppDestination` in `AppRouter.swift`.
4. Create feature modules under `Features/` following the Dictionary example.
5. Apply `.appTheme()` at your app root.

## Architecture

```
App/           → Entry point and root navigation
Core/          → Reusable boilerplate (copy to new projects)
Features/      → Feature-specific code (one folder per feature)
Resources/     → Assets, JSON data, localization files
```

Each feature follows MVVM:

- **Models** — Data structures
- **Services** — Data loading and business logic
- **ViewModels** — UI state (extends `BaseViewModel`)
- **Views** — SwiftUI screens and components

## Customization

- **Branding**: Edit color assets in `Resources/Assets.xcassets` and `AppColors` in `AppTheme.swift`.
- **Navigation**: Extend `AppDestination` enum with new cases.
- **Data**: Implement `DataService` for API, Core Data, or other sources.
