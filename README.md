# SkillLink App

SkillLink is a simple Flutter marketplace for finding and offering services around Kathmandu Valley.

## Run the app

```bash
flutter pub get
flutter run
```

## Current screens

- Splash and onboarding pages introduce the app.
- Sign in and create account pages include a resident/provider role switch.
- The dashboard has Home, Explore, Bookings, and Profile tabs.
- Home and Bookings use sample content for the current prototype.
- Explore shows service listings and supports search and category filters. It uses the API when available and falls back to sample listings.

## Project folders

- `lib/Pages/` contains the splash, onboarding, login, signup, and dashboard pages.
- `lib/views/discovery/` contains the service search page.
- `lib/core/` contains the app theme and API setup.
- `lib/models/`, `lib/repositories/`, and `lib/viewmodels/` contain the listing and booking data code.

The app uses the Roboto font through the shared theme and the existing forest green color palette.
