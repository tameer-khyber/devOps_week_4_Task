# Task 4 – Flutter API App

A Flutter application that demonstrates **HTTP requests**, **JSON parsing**, and **User Profile** display using the [JSONPlaceholder](https://jsonplaceholder.typicode.com/) public REST API.

---

## 📱 Features

### 1. HTTP Requests & JSON Parsing
- Uses the [`http`](https://pub.dev/packages/http) package to fetch data from JSONPlaceholder
- Parses JSON responses into typed Dart models (`User`, `Post`)
- Displays 100 posts in a scrollable `ListView.builder`

### 2. User Profile Screen
- Lists all 10 users with auto-generated avatars, email & city
- Tapping a user opens a full **User Profile Screen** showing:
  - 🖼️ Profile picture (via `ui-avatars.com`)
  - 👤 Name & username
  - 📧 Email, 📞 Phone, 🌐 Website
  - 🏠 Full address
  - 🏢 Company name & catchphrase
  - 📄 5 most recent posts

### 3. Error Handling & Loading Indicators
- `CircularProgressIndicator` shown while data is being fetched
- Typed `ApiException` with descriptive messages for:
  - No internet / network failures
  - HTTP 404 / 5xx server errors
  - Malformed JSON responses
- **Retry button** on all error screens
- Pull-to-refresh on Posts and Users lists

---

## 🏗️ Project Structure

```
lib/
├── main.dart                        # App entry point & theme
├── models/
│   ├── user_model.dart              # User, Address, Company
│   └── post_model.dart              # Post
├── services/
│   └── api_service.dart             # HTTP calls + error handling
├── widgets/
│   └── common_widgets.dart          # Reusable LoadingView & ErrorView
└── screens/
    ├── posts_screen.dart            # Home – list of posts
    ├── users_screen.dart            # All users list
    └── user_profile_screen.dart     # Full user profile
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK ≥ 3.11.0
- Dart SDK ≥ 3.11.0
- An internet connection (for live API data)

### Installation

```bash
# 1. Navigate to the project
cd D:\flutterProjectsAS\devIntern\Task_4

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run                  # default connected device
flutter run -d chrome        # Chrome (web)
flutter run -d android       # Android emulator / device
```

---

## 📦 Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| [`http`](https://pub.dev/packages/http) | ^1.2.1 | HTTP requests to JSONPlaceholder |
| `flutter/material` | SDK | UI framework |

---

## 🌐 API Endpoints Used

| Endpoint | Description |
|----------|-------------|
| `GET /posts` | Fetch all 100 posts |
| `GET /users` | Fetch all 10 users |
| `GET /users/{id}` | Fetch a single user |
| `GET /posts?userId={id}` | Fetch posts by user |

Base URL: `https://jsonplaceholder.typicode.com`

---

## 🎨 UI Design

- **Dark theme** with `#6C63FF` purple accent
- Material 3 enabled
- Cards with rounded corners and subtle borders
- Gradient `SliverAppBar` on the User Profile screen
- Responsive layout — works on mobile and web

---

## 📂 Navigation Flow

```
PostsScreen (Home)
    │
    ├── FAB / AppBar Icon ──▶ UsersScreen
    │                              │
    │                              └── Tap User ──▶ UserProfileScreen
    │
    └── (Pull to refresh reloads posts)
```

---

## 🛡️ Error Handling Strategy

All API calls are wrapped in try/catch blocks that convert low-level exceptions into user-friendly `ApiException` messages:

| Exception | Message Shown |
|-----------|--------------|
| `SocketException` | "No internet connection. Please check your network." |
| HTTP 404 | "Resource not found (404)." |
| HTTP 5xx | "Server error (5xx). Please try again later." |
| `FormatException` | "Invalid response format from server." |
