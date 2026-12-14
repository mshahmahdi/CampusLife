# CampusLife

A Persian-first, offline academic planner for Android, built with Flutter for the Mobile Programming course at Sharif University of Technology. CampusLife brings weekly classes, coursework, exams, and campus events into one place without requiring an account or a backend.

[Android builds](https://github.com/mshahmahdi/CampusLife/actions) · [Releases](https://github.com/mshahmahdi/CampusLife/releases) · [Demo walkthrough](docs/demo.md)

## Features

- **Dashboard:** Review today's activities and upcoming deadlines.
- **Weekly timetable:** Manage recurring class sessions and get a warning when two sessions overlap.
- **Courses and coursework:** Manage courses, assignments, project phases, midterms, finals, and quizzes. Track assignment extensions and check off subtasks for assignments and project phases.
- **Jalali calendar and events:** Browse activities in a monthly calendar and manage personal or university events.
- **Local reminders:** Opt in to a notification 30 minutes before an activity, subject to Android notification permissions.
- **Profile and preferences:** Edit student information and the active term, switch to dark mode, and copy a JSON export to the clipboard.

## Implementation

The interface uses Flutter and Material widgets with Persian right-to-left navigation. `CampusStore` uses `ChangeNotifier` to update the UI and serializes application data to JSON in `SharedPreferences`. Course records, activities, and preferences stay on the device; there is no server or account sync.

- [`lib/main.dart`](lib/main.dart) — screens, navigation, and forms
- [`lib/model.dart`](lib/model.dart) — local persistence and scheduling logic
- [`lib/reminders.dart`](lib/reminders.dart) — local notification scheduling and cancellation
- [`test/`](test/) — model and widget tests
- [`.github/workflows/android-release.yml`](.github/workflows/android-release.yml) — Android build and release automation

## Run locally

Install Flutter (the Android workflow uses **3.47.6**), Java 17, and the Android SDK. Connect an Android device or start an emulator, then run these commands from the repository root:

```sh
flutter pub get
flutter run
```

To run the tests or build a release APK locally:

```sh
flutter test
flutter build apk --release
```

Flutter writes the APK to `build/app/outputs/flutter-apk/app-release.apk`.

## Android releases

A manual GitHub Actions run builds an APK and uploads it as the `CampusLife-Android` artifact for testing. Pushing the `v1.0.0` tag runs the build and publishes the CI-built `app-release.apk` as a GitHub Release asset. Once published, the APK is available under **Assets** on the [Releases page](https://github.com/mshahmahdi/CampusLife/releases).

## Assignment scope

The app implements the assignment's main flows: Home, Timetable, Courses, Course Details, Calendar, Events, and Profile. The current implementation supports one editable term, a monthly calendar without filters, and a fixed reminder lead time. It does not claim pixel-perfect parity with the Figcraft reference.

For more detail, see the [requirements mapping](docs/requirements.md), [design decisions and known gaps](docs/design-deviations.md), and [bonus features](docs/bonus.md).