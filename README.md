# CampusLife — Flutter / Android

A provisional, offline-first implementation of the CampusLife mobile programming homework (1405-1). This archive is **unbuilt source**, not a submission-ready APK. Original assignment and schema were accessible; approved design and full product overview were not. See `docs/requirements.md` and `docs/design-deviations.md` before submission.

## Setup

Install Flutter stable 3.35+ (Dart 3.9+), Android SDK via Android Studio, Java 17 and Python 3. Check `flutter doctor -v`, accept SDK licenses with `flutter doctor --android-licenses`. Connect an Android 7.0+ phone with USB debugging or start an emulator.

From the extracted `campuslife` directory, replace `YOUR_STUDENT_ID` with the actual number (including leading zeros):

```sh
python tools/bootstrap.py --student-id YOUR_STUDENT_ID
flutter pub get
dart format lib test
flutter analyze
flutter test
flutter run
flutter build apk --release
```

The bootstrap helper generates a temporary official Flutter Android project and copies only missing wrapper/scaffolding files into this directory. It does not replace app Dart/Kotlin code or Gradle configuration. `flutter pub get` generates `pubspec.lock`. The archive lacks both the binary Gradle wrapper JAR and lock file because Flutter/Gradle and network downloads were unavailable here. Commit the generated wrapper and lock after a successful build. Do not commit machine-local `local.properties` or private signing keys.

### Identity and assignment conflict

`android/app/build.gradle.kts` reads the exact `campusStudentId` in `android/gradle.properties` (or `CAMPUS_STUDENT_ID`). It sets applicationId to `ir.sharif.mp.<ID>` and substitutes the manifest label with `<ID>`; the Kotlin namespace remains `ir.sharif.mp.campuslife`. No number was supplied, so the fallback is `ir.sharif.mp.campuslife` and `CampusLife DEV`, **not** a valid homework identity. The assignment's numeric-only final segment conflicts with Android's documented requirement that each application-ID segment start with a letter (https://developer.android.com/build/configure-app-module). The exact requested ID is preserved in configuration; if your Android tools reject it, ask the instructor for an approved alternative before changing it. For development testing only, remove the `campusStudentId=` line to use the legal DEV ID. No APK identity was verified.

APK output after a successful build: `build/app/outputs/flutter-apk/app-release.apk`.

Inspect using Android SDK Build Tools:

```sh
aapt dump badging build/app/outputs/flutter-apk/app-release.apk
adb install -r build/app/outputs/flutter-apk/app-release.apk
```

Check the `package:` and `application-label:` output against your course requirements. Release uses Flutter's debug signing configuration, for coursework only.

## Architecture

- `lib/model.dart`: local store, seed, relations, date/status logic and validation. SharedPreferences stores a versioned JSON snapshot; data created once and loaded at startup.
- `lib/main.dart`: RTL Material UI, five main tabs plus profile, detail screens, reusable editors and Jalali calendar. Course activities share a course ID; project phases are grouped by project name; assignments and phases have checklist items. Exams/quizzes remain distinct. All views read the same store.
- `lib/reminders.dart`: reminder eligibility, stable ID and platform channel.
- `android/app/src/main/kotlin/.../MainActivity.kt`: Android inexact AlarmManager and notification receiver; runtime permission on Android 13+.
- `test/`: unit and widget test source; not executed here.

No network service, account, login or cloud sync. Export copies JSON to clipboard, not an external backup file. The active semester can be edited; archive/multi-semester management is not implemented. Android alarms survive ordinary process death but are not restored on reboot or force-stop; Android may delay inexact alarms. No actual device checks were possible.

## Verification

`docs/build-log.txt` contains actual shell outcomes (all five Flutter/Dart commands exited 127, executable not found). YAML parsing, Dart delimiter balance, Python bootstrap syntax and Android XML parsing were checked; these are static checks, not compilation or automated test success. No screenshots of the app, actual design comparison, APK build, install or notification delivery claim is made.

## Presentation

See `docs/demo.md` (Persian), `docs/bonus.md` and `docs/design-deviations.md`.

Reference: https://github.com/sahrif-mp-ir/14051-HW2 (repository license CC BY-NC 4.0). The provisional UI is original implementation; no binary reference assets copied. This is a coursework implementation based on the provided requirements and schema, not an official release.
