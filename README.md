# AutiCare Flutter App 🧒💙

A complete Flutter mobile app for autism therapy — built with clean architecture, beautiful UI, and smooth animations.

## 📱 Screens Included

| Screen | Description |
|--------|-------------|
| Splash / Onboarding | 3-page animated onboarding with page indicator |
| Login | Role toggle (Parent / Therapist / Admin) + Social login |
| OTP Verification | 4-digit code input with countdown timer |
| Home Dashboard | Child stats, today's activities, progress ring, therapist card |
| Activities Library | Category filter chips, featured card, activity cards with progress |
| Assessment | Multi-section questionnaire with animated progress |
| Profile & Settings | Stats grid, achievement badges, toggles |

## 🚀 Getting Started

### Prerequisites
- Flutter SDK ≥ 3.0.0
- Dart ≥ 3.0.0

### Setup

```bash
# 1. Navigate to the project folder
cd auticare

# 2. Get dependencies
flutter pub get

# 3. Run on device or emulator
flutter run

# 4. Build APK
flutter build apk --release

# 5. Build iOS (requires Mac + Xcode)
flutter build ios --release
```

## 📦 Dependencies

| Package | Purpose |
|---------|---------|
| `google_fonts` | Fredoka One + Nunito fonts |
| `fl_chart` | Charts and graphs |
| `percent_indicator` | Circular progress indicators |
| `smooth_page_indicator` | Onboarding dots |

## 🎨 Design Tokens

```dart
// Colors — AppColors
navy      #1A2744
orange    #F5A623
teal      #4ECDC4
sky       #74B9E7
green     #22C55E
pink      #F472B6
purple    #A78BFA
```

## 📁 Project Structure

```
lib/
├── main.dart                  # App entry point
├── theme/
│   └── app_theme.dart         # Colors, fonts, theme config
└── screens/
    ├── splash_screen.dart     # Onboarding
    ├── login_screen.dart      # Authentication
    ├── otp_screen.dart        # OTP verification
    ├── main_screen.dart       # Bottom nav shell
    ├── home_screen.dart       # Dashboard
    ├── activities_screen.dart # Activity library
    ├── assessment_screen.dart # Child assessment
    └── profile_screen.dart    # Profile & settings
```

## 🔮 Next Steps (to complete)

- [ ] Connect to Firebase / Supabase backend
- [ ] Add Arabic (RTL) localization
- [ ] Implement actual activity player screen
- [ ] Add push notifications
- [ ] Therapist dashboard (separate role)
- [ ] Progress charts with fl_chart
