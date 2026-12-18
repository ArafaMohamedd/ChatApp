# Chatify

Chatify is a Flutter chat app for everyday messaging. You sign up with an email, talk one to one in real time, post stories that your friends see in their status bar, and bring an AI assistant into the conversation when you want help writing or translating a message. Everything syncs live through Firebase, so the same chats and stories show up on every device the user signs in on.

## What it does

- Email and password sign-up and sign-in, with a password reset flow
- Real-time one-to-one messaging with text, photos and recorded voice notes
- Link previews in chat, with a Google Safe Browsing check on the link before it opens
- Stories and status updates, with a full-screen viewer for each story
- Profile editing, including a profile photo
- Settings and privacy screens, with light and dark themes
- An AI assistant chat that answers inside the app
- An in-chat translation screen

## Built with

- Flutter and Dart (Dart SDK 3.2 and up)
- Firebase: `firebase_core`, `firebase_auth`, `cloud_firestore` and `firebase_storage`
- BLoC and Cubit through `flutter_bloc` and `bloc`, with `shared_preferences` for local caching
- `dash_chat_2` for the assistant chat UI, and `http` for the OpenRouter and Safe Browsing calls
- `record`, `audioplayers` and `audio_waveforms` for voice messages, `image_picker` and `file_picker` for attachments
- `flutter_linkify`, `url_launcher`, `quickalert`, `showcaseview`, `permission_handler`, `path_provider`, `fluttertoast` and `uuid`

The code is split into `lib/core` for shared utilities and theming, `lib/features` for onboarding, `lib/layout` for the main shell and its Cubit, `lib/models` for the user, message and story models, and `lib/modules` for the auth, chat, status, profile, settings, assistant and translation screens.

## My role

This is my graduation project. I built the app end to end: the screen flow, the Firestore data model behind users, chats, messages and stories, the Cubit state layer, and the assistant and translation features.

## Inside the app

A walk through the main flow: signing in, the chat list, a conversation with a link preview, the translation screen, statuses in both themes, settings, and profile editing.

|  |  |  |
|:--:|:--:|:--:|
| <img src="screenshots/01-welcome.jpg" width="200" alt="Welcome"><br>**Welcome** | <img src="screenshots/02-chats.jpg" width="200" alt="Chats"><br>**Chats** | <img src="screenshots/03-link-preview.jpg" width="200" alt="Conversation with link preview"><br>**Conversation with link preview** |
| <img src="screenshots/04-translation.jpg" width="200" alt="Real-time translation"><br>**Real-time translation** | <img src="screenshots/05-status-dark.jpg" width="200" alt="Status, dark"><br>**Status, dark** | <img src="screenshots/06-status-light.jpg" width="200" alt="Status, light"><br>**Status, light** |
| <img src="screenshots/07-settings-dark.jpg" width="200" alt="Settings, dark"><br>**Settings, dark** | <img src="screenshots/08-settings-light.jpg" width="200" alt="Settings, light"><br>**Settings, light** | <img src="screenshots/09-logout.jpg" width="200" alt="Log out dialog"><br>**Log out dialog** |
| <img src="screenshots/10-privacy.jpg" width="200" alt="Privacy"><br>**Privacy** | <img src="screenshots/11-edit-profile.jpg" width="200" alt="Edit profile"><br>**Edit profile** |

## Running it

```bash
flutter pub get
flutter run
```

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
