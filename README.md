# IronLog

A simple, fully-local gym app for iPhone. Built with **SwiftUI + SwiftData**.

- **Local account** created on-device, unlocked with **Face ID** (falls back to device passcode).
- **6 prepopulated programs** seeded on first launch — each a multi-day split with its own training days and exercises:
  Push Pull Legs (6 days), Upper/Lower (4), Full Body 3× (3), Bro Split (5), Beginner Strength A/B (2), Home Bodyweight (3).
- **Create, edit & delete your own programs** — add training days, and add exercises (sets, reps, rest, notes) per day. Library programs can be duplicated into editable copies.
- No accounts server, no network — everything stays on your phone.

## Structure
A **Program** is a weekly split made of **training days**, and each day holds its **exercises**:

```
Program (e.g. Push Pull Legs)
 └─ WorkoutDay (e.g. Push A — "Chest, Shoulders & Triceps")
     └─ Exercise (e.g. Bench Press — 4 × 6–8, 120s rest)
```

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

## Project structure
```
IronLog/
  IronLogApp.swift     App entry, ModelContainer, first-launch seeding
  Models/              UserProfile, Program, WorkoutDay, Exercise (SwiftData @Model)
  Auth/                AuthManager (Face ID state machine) + KeychainStore
  Data/                SeedData (prepopulated programs)
  Views/               Registration, Lock, MainTab, Program & Day list/detail/editor, Profile
```
