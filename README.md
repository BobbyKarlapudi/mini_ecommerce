# Mini E‑Commerce

A small e‑commerce sample built for an interview task.

## Stack
- **Architecture:** MVVM-ish (Repos + Controllers/State + Views)
- **State management:** Riverpod (StateNotifier + FutureProvider)
- **Networking:** Dio
- **Offline:** SharedPreferences for cached product list + persistent cart
- **Responsive:** Responsive Framework
- **Error Handling:** AsyncValue + retry
- **Bonus:** Dark Mode, basic i18n (EN/HI), Hero animation, CI to build an APK

## Run
```bash
flutter pub get
flutter run
```

## Tests
```bash
flutter test
```
