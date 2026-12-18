# Chatify

Chatify is a social chat app built with Flutter and Firebase. It supports real-time one-to-one conversations, stories and status updates, and account and profile features. AI assistance and translation are available from within the app's chat experience.

## Features

- Email and password sign-up and sign-in, with password reset
- Real-time one-to-one messaging
- Stories and status updates
- Profile editing, including a profile photo
- Privacy and settings screens
- An AI assistant in chat
- An in-chat translation screen

## Tech stack

- Flutter and Dart
- Firebase Core for app initialization
- Firebase Authentication for account flows
- Cloud Firestore for app data and real-time chat updates
- Firebase Storage for uploaded images
- `flutter_bloc` and `bloc` for BLoC/Cubit state management
- `shared_preferences` for local persistence
- `image_picker` for selecting images
- `http` for network requests

## Project structure

- `lib/main.dart` initializes the app and Firebase.
- `lib/core/` contains shared utilities, widgets, and networking code.
- `lib/features/` contains onboarding screens.
- `lib/layout/` contains the main social app layout and its state management.
- `lib/models/social_app/` contains user, message, and story models.
- `lib/modules/social_app/` contains the app's authentication, chat, status, profile, settings, AI, and translation screens.
- `assets/` contains app images and fonts.
- `pubspec.yaml` declares the Flutter package dependencies and app assets.
