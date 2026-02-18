# EventHub Flutter App - Quick Reference Guide

## 🚀 Start in 3 Steps

```bash
cd flutter_app
flutter pub get
flutter run
```

## 📂 Important Files

| File | Purpose |
|------|---------|
| `lib/main.dart` | App entry point |
| `lib/config/app_theme.dart` | Colors, fonts, theme |
| `lib/config/app_constants.dart` | Constants, enums |
| `pubspec.yaml` | Dependencies |
| `README.md` | Full documentation |

## 🎨 Colors (Copy-Paste Ready)

```dart
// Primary Colors
#9D4EDD  // Purple Neon
#3A86FF  // Blue Neon
#00D9FF  // Cyan Accent

// Backgrounds
#0A0E27  // Dark BG
#1A1F4B  // Card BG

// Text
#FFFFFF  // Primary
#B0B3D9  // Secondary

// Status
#00FF88  // Success
#FF3B5C  // Error
#FFA500  // Warning
```

## 🖥️ Screens Directory

```
auth/          → Splash, Login, Signup, OTP, etc.
home/          → Dashboard, Featured Events
events/        → Event Details, Browse
booking/       → Seat Selection, Payment
tickets/       → My Tickets, History
profile/       → User Profile, Settings
common/        → Shared Widgets & Animations
```

## ⚡ Common Commands

```bash
# Development
flutter run                          # Run app
flutter run -v                      # Verbose mode
flutter run --profile               # Profile mode

# Building
flutter build apk --release         # Android
flutter build ios --release         # iOS
flutter build appbundle --release   # Play Store

# Code Quality
flutter analyze                     # Check code
flutter test                        # Run tests
dart format lib/                    # Format code

# Utilities
flutter pub get                     # Get deps
flutter pub run build_runner build  # Generate code
flutter clean                       # Clean project
```

## 📱 Screen List

### Auth Screens
- SplashScreen
- OnboardingScreen
- LoginScreen
- SignupScreen
- OTPScreen
- ForgotPasswordScreen
- RoleSelectionScreen

### Feature Screens
- HomeScreen (with bottom nav)
- EventDetailScreen
- SeatSelectionScreen
- TicketSummaryScreen
- PaymentScreen
- ConfirmationScreen
- MyTicketsScreen
- ProfileScreen

## 🎨 Customize

### Change Primary Color
File: `lib/config/app_theme.dart`
```dart
static const Color primaryNeonPurple = Color(0xFFYOURCOLOR);
```

### Add New Screen
```bash
# 1. Create file
lib/features/[feature]/screens/[screen]_screen.dart

# 2. Import in navigation
# 3. Add route in home screen
```

### Change App Name
```yaml
# pubspec.yaml
name: your_app_name
```

## 📦 Key Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| flutter_riverpod | 2.4.0 | State management |
| firebase_core | 2.24.0 | Firebase |
| google_fonts | 6.0.0 | Typography |
| flutter_animate | 4.1.0 | Animations |
| qr_flutter | 4.1.0 | QR codes |

## 🔧 Configuration

### Theme Colors
`lib/config/app_theme.dart` - Edit color constants

### Constants
`lib/config/app_constants.dart` - Edit app-wide values

### Models
`lib/core/models/` - Define data structures

### Providers
`lib/core/providers/` - State management

## 🎬 Animation Durations

```dart
300ms   // Short animations (buttons)
400ms   // Medium animations (modals)
500ms   // Long animations (transitions)
800ms   // Extra long (screens)
3000ms  // Payment processing
```

## 🌈 Theme System

Dark + Neon design with:
- **Glassmorphism** cards
- **Gradient** buttons
- **Neon** accents
- **Smooth** transitions

## 📋 Project Structure

```
flutter_app/
├── assets/
│   ├── images/           # Generated AI images
│   ├── fonts/            # Poppins font
│   └── animations/       # Lottie files
├── lib/
│   ├── config/          # Theme, constants
│   ├── core/            # Models, providers
│   └── features/        # App screens
├── ios/                 # iOS config
├── android/             # Android config
└── pubspec.yaml         # Dependencies
```

## 🔒 Security Checklist

- [ ] Form validation on inputs
- [ ] Password requirements (8+ chars)
- [ ] OTP verification flow
- [ ] Secure token storage ready
- [ ] API security implemented
- [ ] Database access control ready

## 📊 Performance Tips

1. Use `const` constructors
2. Lazy load images
3. Cache API responses
4. Limit animation duration
5. Profile with DevTools

## 🐛 Debugging

```bash
# Enable debug mode
flutter run -d <device> -v

# Check logs
flutter logs

# Hot reload
Press 'r' during run

# Hot restart
Press 'R' during run

# Stop app
Press 'q' during run
```

## 🔗 Quick Links

- [Flutter Docs](https://flutter.dev/docs)
- [Firebase Docs](https://firebase.google.com/docs)
- [Material Design](https://material.io/design)
- [Riverpod Guide](https://riverpod.dev)
- [Pub.dev](https://pub.dev) - Package repository

## 💡 Pro Tips

1. **Use hot reload** during development
2. **Check app_theme.dart** before modifying UI
3. **Test on multiple devices** (iOS & Android)
4. **Use DevTools** for debugging
5. **Read error messages carefully**

## 🚨 Common Issues

| Issue | Solution |
|-------|----------|
| Build fails | `flutter clean && flutter pub get` |
| Hot reload fails | Use hot restart (R) |
| iOS pods error | `cd ios && pod install` |
| Android emulator slow | Use physical device |
| Riverpod error | Run `flutter pub run build_runner build` |

## 📈 Next Steps

1. **Run the app** - See all screens
2. **Explore code** - Understand structure
3. **Customize** - Change colors/fonts
4. **Integrate** - Add Firebase
5. **Deploy** - Build for stores

## 📞 Support

- Check documentation in root folder
- Review code comments
- Search Flutter docs
- Ask on Stack Overflow
- Check GitHub issues

---

**Version**: 1.0.0  
**Status**: Production Ready  
**Last Updated**: February 2024
