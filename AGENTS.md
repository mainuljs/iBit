# AGENTS.md

## Cursor Cloud specific instructions

### What this repo is

`iBit` currently ships one product: **`EnglishBengaliDictionary`**, a native
**SwiftUI iPhone app** (MVVM) with reusable `Core/` boilerplate. It is an Xcode
project (`EnglishBengaliDictionary/EnglishBengaliDictionary.xcodeproj`) — there
is **no `Package.swift` / SwiftPM manifest**.

> Note: as of this writing the app lives only in draft PR #1
> (branch `cursor/iphone-dictionary-boilerplate-9df5`). The `main` branch is an
> empty placeholder (just `README.md`). Fetch that branch to see the app code.

### Critical platform limitation (Linux Cloud VM)

The Cloud Agent VM is **Ubuntu Linux x86_64**. The full app **cannot be built or
run here**: SwiftUI/UIKit, the iOS SDK, the iOS Simulator, and `xcodebuild` are
**Apple-platform only** and unavailable on Linux. Compiling any `import SwiftUI`
file on Linux fails with `no such module 'SwiftUI'`. Do not spend time trying to
run the UI, lint, or the app on this VM — it is not possible.

To actually build/run/lint/test the app you need **macOS + Xcode 15+ (iOS 17
SDK)**: open the `.xcodeproj` and run on an iPhone simulator (see PR #1 body).

### What CAN be validated on Linux

Only the platform-independent **data layer** (Foundation only), e.g. the
`DictionaryEntry` Codable model + `sample_dictionary.json`. Two options:

- Quick, no toolchain: validate the shipped JSON against the model's fields with
  `python3` (Foundation-free).
- Genuine Swift execution: install the open-source Swift toolchain from
  swift.org (Ubuntu 24.04 build, e.g. `swift-6.0.3-RELEASE-ubuntu24.04`), then
  `swiftc DictionaryEntry.swift <runner>.swift` and run it against
  `sample_dictionary.json`. This compiles the app's real model with the official
  Swift compiler. (This toolchain is a large one-off download and is **not** part
  of the app's intended dev environment, so it is intentionally kept out of the
  startup/update script.)

### Update script

There are no Linux-installable project dependencies (the app is Xcode-only and
`main` has no manifests), so the startup/update script is intentionally a no-op.
