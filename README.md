# Chatify

Chatify is a social chat app built with Flutter and Firebase. It supports real-time one-to-one conversations, stories and status updates, and account and profile features. AI assistance and translation are available from within the app's chat experience.

## Screenshots

|  |  |  |
|:--:|:--:|:--:|
| <img src="screenshots/01-welcome.jpg" width="200" alt="Welcome"><br>**Welcome** | <img src="screenshots/02-chats.jpg" width="200" alt="Chats"><br>**Chats** | <img src="screenshots/03-link-preview.jpg" width="200" alt="Conversation with link preview"><br>**Conversation with link preview** |
| <img src="screenshots/04-translation.jpg" width="200" alt="Real-time translation"><br>**Real-time translation** | <img src="screenshots/05-status-dark.jpg" width="200" alt="Status, dark"><br>**Status, dark** | <img src="screenshots/06-status-light.jpg" width="200" alt="Status, light"><br>**Status, light** |
| <img src="screenshots/07-settings-dark.jpg" width="200" alt="Settings, dark"><br>**Settings, dark** | <img src="screenshots/08-settings-light.jpg" width="200" alt="Settings, light"><br>**Settings, light** | <img src="screenshots/09-logout.jpg" width="200" alt="Log out dialog"><br>**Log out dialog** |
| <img src="screenshots/10-privacy.jpg" width="200" alt="Privacy"><br>**Privacy** | <img src="screenshots/11-edit-profile.jpg" width="200" alt="Edit profile"><br>**Edit profile** |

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

## Running the app

The AI assistant and the link-safety check need API keys, and they are **not**
stored in the source. Pass them at build time:

```bash
flutter run \
  --dart-define=OPENROUTER_API_KEY=your_openrouter_key \
  --dart-define=SAFE_BROWSING_API_KEY=your_google_safe_browsing_key
```

- `OPENROUTER_API_KEY` powers the AI assistant (`lib/modules/social_app/dashchat/chatbot.dart`).
- `SAFE_BROWSING_API_KEY` powers the Google Safe Browsing check used for link previews
  (`lib/modules/social_app/chat_details/chat_details_screen.dart`).

Without the keys the rest of the app (auth, chats, stories, profile, settings)
works normally; the two features that call those APIs show an error instead.

Firebase configuration (`lib/firebase_options.dart` and
`android/app/google-services.json`) is the standard public client config. It is
safe to publish, but the Google API keys in it should be restricted in Google
Cloud to the app's package name and signing certificate.
