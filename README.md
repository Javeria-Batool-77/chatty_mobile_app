# Chatty — Mobile Chat App

Chatty is a real-time one-to-one messaging app built with Flutter. Users sign in
with their Google account, find people by email, and chat with text, emojis and
photos. Built as a Mobile Application Development (MAD) university project.

## Features

- **Google sign-in** — one-tap login with a Google account.
- **One-to-one chat** — real-time text messaging between two users.
- **Add contacts by email** — start a new conversation by adding a user's email.
- **Photo sharing** — send images from the gallery or take one with the camera.
- **Emoji keyboard** — built-in emoji picker inside the chat.
- **Edit and delete messages** — update or remove messages you have sent.
- **Read receipts** — see when your message has been read.
- **Online status and last seen** — shows if a contact is online or when they were last active.
- **Search** — filter your chat list by name or email.
- **Profile management** — change your display name, about text and profile picture.
- **View contact profile** — open a contact's profile from the chat list or chat screen.
- **Save images** — download photos received in a chat to your gallery.

## App flow

1. **Splash screen** — app logo while the app starts up.
2. **Login screen** — sign in with Google.
3. **Home screen** — list of your conversations with the last message of each, plus search and an add-user button.
4. **Chat screen** — message history, text box, emoji, gallery and camera buttons.
5. **Profile screen** — edit your own details and sign out.

## Tech stack

- Flutter (Dart)
- Firebase Authentication, Cloud Firestore and Cloud Storage
- Google Sign-In

## Setup

1. Install [Flutter](https://docs.flutter.dev/get-started/install).
2. Create a Firebase project (enable Authentication with Google, Firestore and Storage).
3. Add your own config. Real config files are gitignored; copy each template and fill it in:
   | Template | Copy to |
   |---|---|
   | `lib/firebase_options.example.dart` | `lib/firebase_options.dart` (or run `flutterfire configure`) |
   | `android/app/google-services.example.json` | `android/app/google-services.json` |
   | `firebase.example.json` | `firebase.json` (optional, FlutterFire CLI output) |

   For iOS/macOS also add your `GoogleService-Info.plist` under `ios/Runner/` / `macos/Runner/`.
4. Run:
   ```bash
   flutter pub get
   flutter run
   ```

## Project structure

```
lib/
├── main.dart              # App entry point and theme
├── api/apis.dart          # Firebase calls (auth, users, messages, storage)
├── models/                # ChatUser and Message models
├── screens/               # Splash, login, home, chat, profile, view profile
├── widgets/               # Chat user card, message card, profile dialog
└── helper/                # Dialog and date/time helpers
```
