# SkillLink App

A campus & neighborhood peer-to-peer service marketplace in Nepal, similar to Kathmandu/Bhaktapur/Lalitpur.

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── app.dart                  # MaterialApp configuration
└── views/
    ├── splash_view.dart      # Splash screen with auto-navigation
    ├── onboarding_view.dart  # Multi-page onboarding
    ├── login_view.dart       # Login form with role toggle
    ├── signup_view.dart      # Registration form with validation
    └── dashboard_view.dart   # Placeholder dashboard

pubspec.yaml                 # Flutter dependencies
```

## Setup Instructions

1. **Install dependencies:**
   ```bash
   cd SkillLink
   flutter pub get
   ```

2. **Run the app:**
   ```bash
   flutter run
   ```

## Sprint 1 Features

### ✓ Completed
1. **Splash Page** (`lib/views/splash_view.dart`)
   - SkillLink branding with logo and tagline
   - Auto-navigates to Onboarding after 3 seconds

2. **Onboarding Page** (`lib/views/onboarding_view.dart`)
   - 3 swipeable pages with icons and descriptions
   - Page indicator dots
   - Skip button (jumps to Login)
   - Next button and Get Started on final page

3. **Login Page** (`lib/views/login_view.dart`)
   - Email and password fields with validation
   - Password visibility toggle
   - Role switcher (Service Provider ↔ Resident)
   - Info banner showing selected role
   - Forgot Password dialog
   - Continue with Google button (placeholder)
   - Sign In navigation to Dashboard

4. **Signup Page** (`lib/views/signup_view.dart`)
   - Full registration form with validation
   - Password confirmation
   - Role toggle with role description
   - Terms & Conditions text
   - Sign Up navigation to Dashboard

5. **Dashboard Page** (`lib/views/dashboard_view.dart`)
   - Placeholder screen with centered text

## App Flow

1. App launches → Splash → Auto-nav to Onboarding
2. Onboarding → (Skip → Login) | (Next → Next page) | (Get Started → Login)
3. Login → Dashboard
4. Login → Signup
5. Signup → Dashboard

## Styling

- **Theme:** Clean light theme
- **Backgrounds:** White (`Colors.white`) and light off-white (`Color.fromARGB(255, 245, 247, 250)`)
- **Primary Color:** Deep forest green (`Color.fromARGB(255, 22, 83, 46)`)
- **Accent Color:** Blue for role indicators
- **Font Size:** 32px for titles, 16px for body, 14px for labels

## Code Style Notes

- Uses `StatefulWidget` with `setState` for local state
- Uses `TextEditingController` for form inputs
- Uses `Form` widget with `GlobalKey` and `validator`
- Uses `ScaffoldMessenger` for `SnackBar` feedback
- Simple, straightforward state management (no BLoC, Riverpod, GetX, etc.)

## Next Steps (Future Sprints)

- Add actual backend integration with API calls
- Connect to Firebase Authentication
- Implement dashboard features (discovery, services, messaging)
- Create service listings and provider profiles
- Add reviews and ratings system
- Implement matching/booking functionality
