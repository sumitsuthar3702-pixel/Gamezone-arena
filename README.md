# GameZone Arena — Flutter starter source

This is a starter source package for a free-to-play multilingual casual games app.
Included in this first build:
- Dark neon home screen
- Gujarati / Hindi / English language selector
- General Knowledge Quiz
- Two-player Tic Tac Toe
- 8-tile Number Puzzle

## Important
This ZIP contains the app source and Flutter package configuration, not a prebuilt APK.
Create the standard Android/Gradle wrapper files using Flutter's `flutter create` command.
No betting, deposits, cash prizes, cash-out, or transferable coins are implemented.
Do not add simulated gambling or money-game features without legal and store-policy review.

## Create the Android project
In a Flutter-enabled cloud workspace or computer terminal:

```bash
flutter create --platforms=android gamezone_arena
```

Then replace:
- `gamezone_arena/pubspec.yaml` with this ZIP's `pubspec.yaml`
- `gamezone_arena/lib/main.dart` with this ZIP's `lib/main.dart`

Run:

```bash
cd gamezone_arena
flutter pub get
flutter run
```

Build an Android APK:

```bash
flutter build apk --release
```

APK output:
`build/app/outputs/flutter-apk/app-release.apk`

## App identity
Display name: GameZone Arena
Suggested Android application ID (set during project creation): `com.gamezonearena.app`

## Next development milestones
1. Add persistent scores and settings.
2. Add Firebase only after privacy rules and account design are ready.
3. Integrate Google Mobile Ads using official test ad unit IDs first.
4. Add a privacy policy, consent flow, age rating, and Play Store listing.
5. Test all languages, accessibility, and ad placement before release.
