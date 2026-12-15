# EduQuest Flutter

EduQuest is a Flutter education app using **Provider** for state management and **sqflite** for local SQLite storage. It includes sign-in/sign-up screens, a home screen, and a local data layer with models and database helpers.

## Features
- Sign in and sign up screens
- Home screen
- Local SQLite persistence (sqflite)
- Provider-based state management
- Organized data layer (db + models)

## Tech Stack
- Flutter / Dart (SDK ^3.9.2)
- Provider
- sqflite

## Project Structure
~~~
EduQuest_Flutter/
└── eduquest_flutter/
    ├── lib/
    │   ├── data/          # db/ and models/
    │   ├── providers/
    │   ├── screens/       # home_screen, signin_screen, signup_screen
    │   └── main.dart
    ├── pubspec.yaml
    └── test/
~~~

## Getting Started

### Prerequisites
- Flutter SDK (Dart ^3.9.2)

### Run
~~~bash
cd eduquest_flutter
flutter pub get
flutter run
~~~

## Author
**Amir El Ouni (AMIROUNI)** — [GitHub](https://github.com/AMIROUNI)
