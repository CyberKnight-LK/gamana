# Gamana — Sri Lanka Smart Bus Booking (Flutter Demo)

Complete 9-screen Flutter prototype matching the **Gamana** UI/UX design system:
1. **Login Screen** (Google Sign-In + Email/Password)
2. **Profile Setup** (Full Name, +94 Mobile, EN / සිංහල / தமிழ், Home Town)
3. **Home Screen** (Auto-GPS Nearest Halt Map + Highway Express & Normal Route + All/A/C/Semi-Luxury/Normal filters)
4. **Smart Route & Auto-Halt Search** (Auto-snapping destination to nearest bus halt)
5. **Available Buses & Date Switcher** (Interactive date strip, category filters, full start -> pickup -> drop-off timeline)
6. **Interactive Seat Selection** (2x2 cabin map, live passenger count & LKR fare)
7. **Confirm & Pay** (Live 5-minute seat hold timer, PayHere / LankaQR / FriMi & Genie options)
8. **Digital Bus E-Ticket** (QR Code with centered Gamana logo + real **Share JPG** & **Save/Share PDF** export)
9. **Live Bus Tracking** (Animated live route map, ETA pill, progress stepper, Drop-off Alarm toggle)

## How to Build Your Demo APK (3 Commands)

Open this folder in **Google Antigravity** (or VS Code / Android Studio) and run:

```bash
# 1. Generate Android & iOS native project folders for your installed Flutter SDK
flutter create . --platforms=android,ios

# 2. Install packages
flutter pub get

# 3. Build your demo Android APK (or run directly on emulator/phone)
flutter build apk --release
```

Your demo APK will be generated at:
`build/app/outputs/flutter-apk/app-release.apk`

> **Tip:** To run immediately on a connected Android phone or emulator, just run `flutter run`.
