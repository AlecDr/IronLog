# IronLog

A simple, fully-local gym app for iPhone. Built with **SwiftUI + SwiftData**.

- **Local account** created on-device, unlocked with **Face ID** (falls back to device passcode).
- **6 built-in programs** — each a multi-day split with its own training days and exercises:
  Push Pull Legs (6 days), Upper/Lower (4), Full Body 3× (3), Bro Split (5), Beginner Strength A/B (2), Home Bodyweight (3).
- **Illustrated how-to for every exercise** — start/finish photos plus numbered step-by-step instructions, from the public-domain [Free Exercise DB](https://github.com/yuhonas/free-exercise-db) (bundled, works offline).
- **Trilingual** — full **English / Español / Português (BR)**, including exercise names and instructions. Auto-detects the device language with a manual override in Profile; switches instantly with no restart.
- **Create, edit & delete your own programs** — add training days, and add exercises (pick from the library to get a how-to guide, or enter your own). Library programs can be duplicated into editable copies.
- No accounts server, no network — everything stays on your phone.

## Structure
A **Program** is a weekly split made of **training days**, and each day holds its **exercises**:

```
Program (e.g. Push Pull Legs)
 └─ WorkoutDay (e.g. Push A — "Chest, Shoulders & Triceps")
     └─ Exercise (e.g. Bench Press — 4 × 6–8, 120s rest) → how-to guide (photos + steps)
```

The **library programs and exercise guides** live in a bundled, localized catalog
(`IronLog/Content/`), resolved to the active language at render time — so library
content and all UI switch language instantly. Only the user's **custom programs**
are stored in SwiftData. Exercise photos are bundled in `IronLog/ExerciseImages/`.

## Requirements
- macOS with **Xcode 16+** (developed against Xcode 26.5, iOS 17+ target)
- [XcodeGen](https://github.com/yonyz/XcodeGen): `brew install xcodegen`

## Project setup
The `.xcodeproj` is generated from `project.yml` (not committed). To produce it:

```sh
xcodegen generate
```

## Run in the Simulator
```sh
xcodebuild -project IronLog.xcodeproj -scheme IronLog \
  -destination 'platform=iOS Simulator,name=iPhone 17' build

xcrun simctl install booted build/Build/Products/Debug-iphonesimulator/IronLog.app
xcrun simctl launch booted com.ironlog.app
```

To test the Face ID lock screen in the Simulator: **Features → Face ID → Enrolled**,
then use **Features → Face ID → Matching Face** / **Non-matching Face**.

> Tip: `SIMCTL_CHILD_IRONLOG_UITEST=1 xcrun simctl launch booted com.ironlog.app`
> skips the lock screen and auto-creates a profile (DEBUG builds only) — handy for
> exercising the main screens without manual Face ID.

## Run on your iPhone
Open `IronLog.xcodeproj` in Xcode, select the **IronLog** target → **Signing & Capabilities**,
set your Apple ID as the signing team (free personal team works), plug in your phone, and Run.

> Tip: `SIMCTL_CHILD_IRONLOG_HOWTO=bench_press` (DEBUG) opens an exercise's how-to
> screen directly, and `app_language_override` in UserDefaults forces a language —
> both used for screenshot verification.

## Project structure
```
IronLog/
  IronLogApp.swift     App entry, ModelContainer, environment wiring
  Models/              UserProfile, Program, WorkoutDay, Exercise (SwiftData @Model)
  Auth/                AuthManager (Face ID state machine) + KeychainStore
  Localization/        AppLanguage, LocalizationManager, UIStrings (EN/ES/PT-BR)
  Content/             ExerciseGuide + ProgramCatalog (localized) + display view-models
  ExerciseImages/      Bundled start/finish photos (Free Exercise DB, public domain)
  Views/               Registration, Lock, MainTab, Program/Day/Exercise screens, editors, Profile
```
