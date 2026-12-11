# User Feedback App

A Flutter app for collecting, reviewing, and exporting user feedback. The guided flow captures submitter contact details, device and issue information, optional media, and a final review before saving the report.

## Screenshots

<p align="center">
  <img src="assets/screenshots/1.jpeg" width="32%" alt="Submitter details, step 1" />
  <img src="assets/screenshots/2.jpeg" width="32%" alt="Issue details, step 2" />
  <img src="assets/screenshots/3.jpeg" width="32%" alt="Media collection, step 3" />
</p>

<p align="center">
  <img src="assets/screenshots/4.jpeg" width="32%" alt="Feedback review, step 4" />
  <img src="assets/screenshots/5.jpeg" width="32%" alt="Thank-you screen, step 5" />
  <img src="assets/screenshots/6.jpeg" width="32%" alt="Feedback list" />
</p>

## Features

- Email and password registration and login, plus Google sign-in
- Five-step feedback submission flow with animated progress
- Optional image and video attachments
- Review screen before submission and confirmation with a feedback reference
- Local feedback storage using Drift
- Feedback list and detail views
- Biometric verification before exporting feedback
- Light and dark Material 3 themes

## Built with

- Flutter and Dart
- `flutter_bloc` for presentation state
- Firebase Authentication and Google Sign-In
- Drift for local feedback storage
- `image_picker` for media attachments
- `local_auth` for biometric export verification

## Getting started

### Prerequisites

- Flutter SDK compatible with the Dart SDK constraint in `pubspec.yaml`
- A Firebase project configured for the platforms you want to run
- Android Studio, Xcode, or another IDE with the relevant platform toolchain

### Configure Firebase

1. Add the app's Android and/or iOS application to your Firebase project.
2. Add the platform configuration files required by FlutterFire (for example, `google-services.json` for Android and `GoogleService-Info.plist` for iOS).
3. Enable Email/Password and Google providers in Firebase Authentication.
4. Complete the Google Sign-In platform setup for the platforms you use.

### Run

```sh
flutter pub get
flutter run
```

## Project layout

```text
lib/
  core/
    theme/                 App color schemes, typography, and transitions
  features/
    auth/                  Firebase authentication
    feedback/              Feedback flow, local database, and export
    home/                  Persistent bottom navigation
assets/
  screenshots/             App screenshots used above
```
