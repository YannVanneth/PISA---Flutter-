<p align="center">
  <img src="assets/pisa.png" alt="PISA Logo" width="140" />
</p>

<h1 align="center">PISA — Recipe &amp; Cooking App</h1>

<p align="center">
  A cross-platform Flutter recipe discovery and cooking companion app with Khmer &amp; English localization, smart filtering, community engagement, real-time notifications, and a Gemini-powered AI chat assistant.
</p>

---

## Features

- **Recipe Discovery**: Browse popular recipes, Khmer cuisine, and categorized dishes (Soup, Fried, Dessert, and more) with shimmer loading states.
- **Recipe Details & Cooking Steps**: View full ingredient lists, preparation duration, step-by-step cooking instructions, and user ratings.
- **Smart Search & Filters**: Search recipes and filter results by categories and ingredients.
- **Favorites**: Bookmark and manage your favorite recipes.
- **Community Interaction**: Rate recipes, post comments, reply in nested threads, and like comments.
- **AI Cooking Assistant**: Built-in chat powered by Google Gemini (`google_generative_ai`) for cooking tips and recipe help.
- **Authentication & Profile**:
  - Email/password sign-up and sign-in with OTP verification
  - Google Sign-In and Facebook Login
  - Profile information and password management
  - Secure token storage via `flutter_secure_storage`
- **Real-Time & Push Notifications**: Live updates for comments, replies, and likes powered by Pusher Channels, Firebase Cloud Messaging (FCM), and local notifications.
- **Bilingual Support**: Seamless switching between **English (`en`)** and **Khmer (`km`)**.
- **Light & Dark Mode**: Dynamic theme switching managed via GetX.
- **Connectivity & Deep Linking**: Automatic offline detection with a fallback screen and deep-link routing via `app_links`.

---

## Tech Stack

| Layer | Technology |
| --- | --- |
| **Framework** | Flutter (Dart SDK `^3.6.0`) |
| **State Management & Routing** | [GetX](https://pub.dev/packages/get) |
| **Networking** | [Dio](https://pub.dev/packages/dio) + `flutter_secure_storage` |
| **AI Assistant** | [Google Generative AI (Gemini)](https://pub.dev/packages/google_generative_ai) |
| **Real-Time Events** | [Pusher Channels](https://pub.dev/packages/pusher_channels_flutter) |
| **Push & Local Notifications** | Firebase Core, Firebase Messaging, `flutter_local_notifications` |
| **Social Auth** | `google_sign_in`, `flutter_facebook_auth` |
| **Serialization** | `json_annotation`, `json_serializable`, `build_runner` |

---

## Project Structure

```text
lib/
├── main.dart                     # App entry point, initialization, connectivity & deep links
├── controller/                   # Global controllers (AI chat, theme)
├── core/
│   ├── constants/                # API client (PisaServer), icons, styles, light/dark themes
│   ├── models/                   # Shared models (category, step)
│   ├── service/                  # Firebase Messaging service
│   ├── utils/                    # Asset paths, formatting helpers, local notifications
│   └── widgets/                  # Shared UI widgets and shimmer loaders
├── data/                         # Static category and search data
├── features/
│   ├── Splash Screen/            # Splash screen
│   ├── boarding_screen/          # Onboarding flow
│   ├── welcome_user/             # Welcome splash screen
│   ├── authentication/           # Login, register, OTP, verify, settings, profile & password
│   ├── bottom_nav/               # Main bottom navigation shell
│   ├── home_screen/              # Home feed, popular & categorized recipes
│   ├── search_screen/            # Recipe search
│   ├── filter_screen/            # Multi-criteria recipe filtering
│   ├── details/                  # Recipe details, ratings, and nested comments
│   ├── favorite_screen/          # Saved favorite recipes
│   ├── chat/                     # Gemini AI chat screen
│   └── notification/             # Notification feed and Pusher integration
├── routes/                       # Route names and GetPage definitions
├── translations/                 # English & Khmer translation loader (PISATranslations)
└── widgets/                      # Reusable app components
```

---

## Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (with Dart `^3.6.0`)
- Android Studio / Xcode for running on Android or iOS
- A Firebase project configured for Android (`android/app/google-services.json`) and iOS (`GoogleService-Info.plist`)

---

## Getting Started

### 1. Clone the repository

```bash
git clone git@github.com:YannVanneth/PISA---Flutter-.git
cd PISA---Flutter-
```

### 2. Configure environment variables

Create a `.env` file in the project root (loaded via `flutter_dotenv` on startup):

```env
API_URL=https://your-api-base-url/api
GOOGLE_CLIENT=your_google_android_client_id
SERVER_CLIENT=your_google_server_client_id
PUSHER_API_KEY=your_pusher_api_key
PUSHER_CLUSTER=ap1
```

> **Note:** Also configure your Gemini API key in `lib/controller/chat_controller.dart` (or load it from `.env`) before using the AI chat feature.

### 3. Install dependencies

```bash
flutter pub get
```

### 4. Generate code (if modifying JSON models)

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 5. Run the app

```bash
flutter run
```

---

## Building for Release

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release
```

---

## Localization

Translations are organized per feature and aggregated in `lib/translations/pisa_localizations.dart` (`PISATranslations`), supporting:

- **English** (`en`)
- **Khmer** (`km`)

Users can switch languages at runtime from the app settings.
