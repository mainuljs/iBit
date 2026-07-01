# English–Bengali Dictionary (iOS)

A SwiftUI iPhone app with a **reusable boilerplate** and a sample **English to Bengali dictionary** with 25 words.

## Requirements

- Xcode 15+
- iOS 17.0+
- macOS (for building and running on Simulator or device)

## Quick Start

1. Open `EnglishBengaliDictionary/EnglishBengaliDictionary.xcodeproj` in Xcode.
2. Select an iPhone simulator (e.g. iPhone 15).
3. Press **⌘R** to build and run.

## Project Structure

```
EnglishBengaliDictionary/
├── EnglishBengaliDictionary.xcodeproj
└── EnglishBengaliDictionary/
    ├── App/                    # App entry & root navigation
    ├── Core/                   # Reusable boilerplate (copy to new apps)
    ├── Features/
    │   └── Dictionary/         # English–Bengali dictionary feature
    └── Resources/
        ├── Assets.xcassets
        └── sample_dictionary.json
```

## Reusable Boilerplate

The `Core/` folder is designed to be copied into new projects. It includes:

- **Theme system** — Colors, typography, spacing
- **UI components** — Search bar, loading, error, empty state, cards
- **Navigation** — `AppRouter` with type-safe destinations
- **Base view model** — Shared loading/error handling
- **Data service** — Generic JSON bundle loader

See [Core/README.md](EnglishBengaliDictionary/Core/README.md) for reuse instructions.

## Dictionary App Features

- Browse 25 sample English–Bengali words grouped alphabetically
- Search in English or Bengali (বাংলা)
- Word detail screen with phonetic, part of speech, examples, and synonyms
- Dark mode support

## Sample Data

Dictionary entries are stored in `Resources/sample_dictionary.json`. Each entry includes:

| Field | Description |
|-------|-------------|
| `english` | English word or phrase |
| `bengali` | Bengali translation (বাংলা) |
| `phonetic` | IPA pronunciation |
| `part_of_speech` | noun, verb, adjective, etc. |
| `example_english` / `example_bengali` | Usage examples |
| `synonyms` | Related English words |

To add more words, append objects to the JSON array and rebuild.

## Creating a New App from This Boilerplate

1. Duplicate the project folder and rename it.
2. Update `AppConfiguration.swift` and bundle identifier in Xcode.
3. Replace or add features under `Features/`.
4. Keep `Core/` as-is or extend it for your needs.

## License

MIT
