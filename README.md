# TraceBack

> **Khoi hui cheezein aur log, wapas ghar tak**  
> Lost & Found + Missing Person App for Pakistan

TraceBack is a community-driven mobile application that helps people find lost items, report found items, and locate missing persons. Built with Flutter for Android.

---

## ✨ Features

- **📋 Multi-type Listings** — Report Lost, Found, or Missing Person items
- **🤖 AI Matching** — Smart matching between lost and found reports
- **🔐 Ownership Verification** — Security questions to verify item ownership
- **💬 In-App Chat** — Secure messaging between finders and owners
- **🚨 Emergency SOS** — Broadcast missing person alerts to nearby users
- **🏆 Trust Points & Leaderboard** — Gamified community trust system
- **🔔 Smart Notifications** — Location-based alerts for nearby matches
- **📍 Location-aware** — Distance-based feed with city filtering
- **🛡️ Fraud Detection** — AI-powered suspicious report flagging
- **👮 Police Integration** — Submit reports directly to police stations

---

## 📱 Screens

| Screen | Description |
|--------|-------------|
| Splash | Animated brand intro |
| Onboarding | 3-step feature walkthrough |
| Auth | Phone number login |
| OTP | Verification code entry |
| Home Feed | Category-filtered lost/found/missing feed |
| Search | Full-text search with filters |
| Post Creation | Multi-step wizard with photo, details, questions, reward |
| Post Success | Confirmation with boost option |
| Detail | Full item view with map, owner info, verification |
| Verify | Security question ownership verification |
| Verify Success | Unlocked contact info |
| Chats | Conversation list with unread indicators |
| Chat | Individual conversation with mark-resolved |
| Notifications | Activity feed with unread badges |
| Profile | User stats, badges, settings, wallet |
| Leaderboard | Top contributors podium + rankings |

---

## 🛠️ Tech Stack

- **Framework:** Flutter 3.x (Dart)
- **State Management:** Provider
- **Fonts:** Google Fonts (Poppins)
- **Icons:** Font Awesome Flutter
- **Maps/Location:** Geolocator + Geocoding
- **Storage:** Shared Preferences
- **Phone Auth:** URL Launcher

---

## 📂 Project Structure

```dart
lib/
├── main.dart              # App entry point
├── app.dart               # MaterialApp + routing
├── data/
│   └── sample_data.dart   # Mock data for development
├── models/
│   ├── feed_item.dart     # Lost/Found/Missing item model
│   ├── category.dart      # Category model
│   ├── chat_item.dart     # Chat conversation model
│   ├── notification.dart  # Notification model
│   └── user_profile.dart  # User profile model
├── providers/
│   └── app_state.dart     # Provider state management
├── screens/
│   ├── splash_screen.dart
│   ├── onboarding_screen.dart
│   ├── auth_screen.dart
│   ├── otp_screen.dart
│   ├── home_screen.dart
│   ├── search_screen.dart
│   ├── post_creation_screen.dart
│   ├── post_success_screen.dart
│   ├── detail_screen.dart
│   ├── verify_screen.dart
│   ├── verify_success_screen.dart
│   ├── chats_screen.dart
│   ├── chat_screen.dart
│   ├── notifications_screen.dart
│   ├── profile_screen.dart
│   └── leaderboard_screen.dart
├── theme/
│   ├── app_theme.dart      # Light & dark ThemeData
│   └── colors.dart         # Color constants & gradients
├── utils/
│   └── format.dart         # Number formatting utility
└── widgets/
    ├── avatar.dart          # Gradient avatar widget
    ├── bottom_nav.dart      # Bottom navigation bar
    ├── feed_card.dart       # Feed list item card
    ├── status_pill.dart     # Status badge widget
    └── top_bar.dart         # Top app bar widget
```

---

## 🚀 Setup & Run

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (3.x)
- Android Studio / VS Code
- Android emulator or physical device

### Installation

```bash
# Clone the repository
git clone https://github.com/<your-username>/traceback-app.git
cd traceback-app

# Install dependencies
flutter pub get

# Run on emulator/device
flutter run

# Build APK
flutter build apk --release
```

---

## 📄 License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

---

## 🤝 Contributing

1. Fork the repo
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request
