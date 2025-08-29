# MindMe Prototype (Flutter)

A minimal, extensible Flutter project that replicates the prototype flow in your screenshot:
Welcome ➜ Onboarding ➜ Sign Up / Sign In ➜ OTP ➜ Name ➜ Allow Notifications ➜ All Set

## Run
```bash
flutter pub get
flutter run
```

## Structure (Clean-ish)
```
lib/
  src/
    core/
      router/
      theme/
    features/
      onboarding/
      auth/
      notifications/
      common/
```

State management uses `flutter_bloc` (Cubit). All business logic is mocked to keep the UI tappable.
You can connect real APIs later inside `data/` and `domain/` layers.
