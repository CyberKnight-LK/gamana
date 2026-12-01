# Gamana — Flutter Demo (source + web build)

Gamana — Smart Bus Travel Across Sri Lanka. PickMe/Uber-style bus booking app.
9 screens: Login, Profile Setup, Home, Smart Search, Bus Results, Seat Selection,
Checkout, QR Ticket, Live Tracking. Deep Navy #0F172A + Emerald Green #10B981.

## What is in this zip
- `lib/` — full Flutter source (Gemini code, fixed and verified)
- `android/` + `ios/` + `web/` — platform folders (generated with `flutter create`)
- `pubspec.yaml` — dependencies. NOTE: `image` is pinned to 4.5.4 via
  `dependency_overrides` because image 4.11.0 calls a method that does not
  exist in archive 4.0.9 (the max pdf 3.12 allows). Do not remove that pin
  unless you upgrade pdf/printing to versions that need Dart 3.12+.
- `test/widget_test.dart` — widget test (passes)

## Verified on 2026-12-01 (Flutter 3.35.7, Dart 3.9.2)
- `flutter pub get` — OK
- `flutter analyze` — no errors (7 info-level const warnings only)
- `flutter test` — All tests passed
- `flutter build web --release` — OK, output in `build/web/`

## Run the web demo (no Android SDK needed)
```
flutter pub get
flutter run -d chrome
```
Or serve the built `build/web/` folder with any static server and open index.html.

## Build the APK in the cloud — Codemagic (no desktop needed)
1. GitHub eke (CyberKnight-LK account) new repo ekak hadanna, e.g. `gamana`.
2. Me zip eka unzip karala files tika repo ekata upload karanna
   (GitHub web: Add file > Upload files — `codemagic.yaml` ekath thiyenna ona).
3. codemagic.io eke GitHub walin sign in karanna, repo eka add karanna.
4. Workflow eka `Gamana Android APK` select karala **Start build** gahanna.
5. Build iwara unama **Artifacts** walin `app-release.apk` download karala
   phone eke install karanna.

Backup: `.github/workflows/build-apk.yml` ekath thiyenawa — repo ekata push
karama GitHub Actions automatically APK eka hadanawa, Actions tab eke
Artifacts walin ganna puluwan (Codemagic account ekak onna na).

## Build the APK on a PC (needs a machine where Java/Gradle localhost works)
```
flutter pub get
flutter build apk --release
```
APK: `build/app/outputs/flutter-apk/app-release.apk`

On the VM where this was prepared, the APK build was BLOCKED: Java TCP
connections to localhost get corrupted there ("Unexpected type tag 109",
Gradle daemon cannot talk to its client), on Gradle 8.12 and 7.6.4 alike.
Python/Node localhost works, Java does not. It is an environment limit,
not the app code. Build the APK on your own PC (Antigravity / Android
Studio) or with a cloud builder such as Codemagic.
