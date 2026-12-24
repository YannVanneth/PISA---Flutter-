<p align="center">
  <img src="assets/pisa.png" alt="PISA Logo" width="140" />
</p>

<h1 align="center">PISA — Recipe &amp; Cooking App</h1>

<p align="center">
  A cross-platform Flutter recipe discovery and cooking companion app built with Clean Architecture, Material 3 light &amp; dark themes, Khmer &amp; English localization, smart search &amp; filtering, community comments, real-time notifications, and a Gemini-powered AI Chef.
</p>

---

## Screenshots

### Onboarding & Authentication

| Splash | Onboarding | Sign In | Create Account |
| :---: | :---: | :---: | :---: |
| <img src="docs/screenshots/01_splash.png" width="200" alt="Splash Screen" /> | <img src="docs/screenshots/02_onboarding.png" width="200" alt="Onboarding Screen" /> | <img src="docs/screenshots/03_login.png" width="200" alt="Login Screen" /> | <img src="docs/screenshots/04_register.png" width="200" alt="Register Screen" /> |

| Reset Password | OTP Verification | Edit Profile | Change Password |
| :---: | :---: | :---: | :---: |
| <img src="docs/screenshots/05_verify_email.png" width="200" alt="Verify Email Screen" /> | <img src="docs/screenshots/06_otp.png" width="200" alt="OTP Screen" /> | <img src="docs/screenshots/18_update_profile.png" width="200" alt="Edit Profile Screen" /> | <img src="docs/screenshots/19_update_password.png" width="200" alt="Change Password Screen" /> |

### Discovery, Search & Cooking

| Home (Light) | Home (Dark Graphite) | Search & Filter | Category Feed |
| :---: | :---: | :---: | :---: |
| <img src="docs/screenshots/07_home_light.png" width="200" alt="Home Light" /> | <img src="docs/screenshots/08_home_dark.png" width="200" alt="Home Dark" /> | <img src="docs/screenshots/09_search.png" width="200" alt="Search Screen" /> | <img src="docs/screenshots/10_category_filter.png" width="200" alt="Category Filter Screen" /> |

| Detail — Ingredients | Detail — Cooking Steps | Detail — Ratings & Comments | Favorites |
| :---: | :---: | :---: | :---: |
| <img src="docs/screenshots/11_recipe_detail_ingredients.png" width="200" alt="Recipe Ingredients" /> | <img src="docs/screenshots/12_recipe_detail_steps.png" width="200" alt="Recipe Steps" /> | <img src="docs/screenshots/13_recipe_detail_reviews.png" width="200" alt="Recipe Reviews" /> | <img src="docs/screenshots/14_favorites.png" width="200" alt="Favorites Screen" /> |

### AI Chef, Notifications & Settings

| PISA AI Chef | Notifications | Settings |
| :---: | :---: | :---: |
| <img src="docs/screenshots/15_ai_chef_chat.png" width="200" alt="AI Chef Chat" /> | <img src="docs/screenshots/16_notifications.png" width="200" alt="Notifications Screen" /> | <img src="docs/screenshots/17_settings.png" width="200" alt="Settings Screen" /> |

---

## Features

- **Recipe Discovery**: Browse popular recipes, Khmer cuisine, and categorized dishes (Soup, Stir-Fry, Grill, Bakery, and more) with pull-to-refresh, pagination, and shimmer loading states.
- **Recipe Details & Cooking Steps**: Collapsible hero header, full ingredient checklist, step-by-step cooking instructions (with Khmer numeral support), star ratings, and nested comments with likes & replies.
- **Smart Search & Filters**: Debounced search across recipes, categories, and multi-select ingredients.
- **Favorites**: Optimistic bookmarking and dedicated saved recipes tab with pull-to-refresh.
- **PISA AI Chef**: Built-in cooking assistant powered by Google Gemini (`google_generative_ai`) with quick prompt chips and full dark-mode support.
- **Authentication & Profile**:
  - Email/password sign-up and sign-in with OTP verification & password reset
  - Google Sign-In (`google_sign_in` v7) and Facebook Login
  - Profile & avatar editing with secure token storage (`flutter_secure_storage`)
- **Real-Time & Push Notifications**: Live comment, reply, and like notifications via Pusher Channels, Firebase Cloud Messaging (FCM), and local notifications.
- **Bilingual Support & Theming**: Instant switching between **English (`en`)** and **Khmer (`km`)** (with automatic Poppins / Kantumruy Pro typography) and persisted **Light / Dark** Material 3 themes.
- **Connectivity & Deep Linking**: Offline detection with retry UI and deep-link routing via `app_links`.

---

## Tech Stack

| Layer | Technology |
| --- | --- |
| **Framework** | Flutter `>=3.47.0` (Dart SDK `^3.13.0`) |
| **Architecture** | Feature-First Clean Architecture (`data` / `domain` / `presentation`) |
| **State Management & Routing** | [GetX](https://pub.dev/packages/get) |
| **Networking & Storage** | [Dio](https://pub.dev/packages/dio) + `flutter_secure_storage` |
| **AI Assistant** | [Google Generative AI (Gemini)](https://pub.dev/packages/google_generative_ai) |
| **Real-Time & Notifications** | Pusher Channels, Firebase Messaging, `flutter_local_notifications` |
| **Assets & Codegen** | `lazy_asset_generator` (`^1.9.0`), `flutter_launcher_icons`, `json_serializable` |

---

## Project Structure (Clean Architecture)

```text
lib/
├── main.dart                         # App entry point, DI bootstrap, and Material 3 theme wiring
├── core/
│   ├── config/                       # AppEnv (.env loader)
│   ├── controllers/                  # AppController (connectivity & deep links)
│   ├── error/                        # Typed Exceptions & Failures
│   ├── network/                      # Singleton ApiClient (Dio + auth interceptor)
│   ├── routes/                       # AppRoutes & AppPages
│   ├── services/                     # FirebaseMessaging, LocalNotification, Pusher services
│   ├── storage/                      # SecureStorageService
│   ├── theme/                        # AppColors, AppTheme (M3 light/dark), ThemeController
│   ├── translations/                 # AppTranslations (English & Khmer)
│   ├── utils/                        # AppAssets, FormatUtils, Validators
│   └── widgets/                      # AppButton, AppTextField, RecipeCard, StateViews
└── features/
    ├── auth/                         # data / domain / presentation (login, register, OTP, profile)
    ├── chat/                         # domain / presentation (Gemini AI Chef)
    ├── favorites/                    # data / domain / presentation
    ├── navigation/                   # Material 3 bottom NavigationBar shell
    ├── notifications/                # data / domain / presentation
    ├── onboarding/                   # presentation
    ├── recipes/                      # data / domain / presentation (home, filter, search, detail)
    ├── settings/                     # presentation (theme, language, profile, logout)
    └── splash/                       # presentation (splash & welcome screens)
```

---

## Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) `>=3.47.0` (Dart `^3.13.0`)
- Android Studio / Xcode for Android or iOS builds
- Firebase config files for Android (`android/app/google-services.json`) and iOS (`GoogleService-Info.plist`)

---

## Getting Started

### 1. Clone the repository

```bash
git clone git@github.com:YannVanneth/PISA---Flutter-.git
cd PISA---Flutter-
```

### 2. Configure environment variables

Create a `.env` file in the project root (and list `- .env` under `flutter.assets` in `pubspec.yaml` locally if bundling it — `.env` is ignored by Git):

```env
API_URL=https://your-api-base-url/api
GOOGLE_CLIENT=your_google_android_client_id
SERVER_CLIENT=your_google_server_client_id
PUSHER_API_KEY=your_pusher_api_key
PUSHER_CLUSTER=ap1
GEMINI_API_KEY=your_gemini_api_key
```

### 3. Install dependencies & run

```bash
flutter pub get
flutter run
```

### 4. Verify & test

```bash
flutter analyze
flutter test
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
