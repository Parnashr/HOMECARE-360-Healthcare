# HOMECARE 360 Android app

Flutter patient app source foundation.

## Prerequisites
- Flutter stable SDK
- Android Studio / Android SDK
- Java version supported by the installed Flutter SDK

## Configure and run
The app reads the Supabase project URL and publishable key from build-time defines. Do not add service-role keys or other secrets to this public repository.

```bash
flutter pub get
flutter run --dart-define=SUPABASE_URL=https://iivuhjedakhyeuxhqiig.supabase.co --dart-define=SUPABASE_PUBLISHABLE_KEY=YOUR_SUPABASE_PUBLISHABLE_KEY
```

## Current scope
- Telugu-first patient home screen and service tiles
- Phone number registration / OTP verification screen using Supabase Auth
- Authenticated users are routed to the patient home screen
- Backend URL and publishable key are supplied at build time

## Important setup still required
- Enable Phone provider in Supabase Auth.
- Configure an SMS provider and its credentials in Supabase Auth. Real OTP delivery will not work until this is done; SMS charges may apply.
- Test on a real device with a test phone number before production.
- Android platform scaffolding is generated in the GitHub Actions runner for each build; it is not yet committed as a persistent native project. The new Android workflow runs `flutter analyze`, builds a debug APK, and uploads it as a 14-day artifact. The first workflow run must pass before a build can be called successful.

Do not add service-role keys, provider credentials, real patient information, or medical records to this public repository.
