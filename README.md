# 🍽️ Food Calorie Analyzer

> Photograph a piece of fruit and get its estimated weight and calories. Flutter client for a food-detection API.

## What it does
- Take a photo or pick one from the gallery
- Uploads it to the detection API and shows the calories, weight and volume it returns
- Short onboarding: age, weight and profile

## Built with
Flutter · go_router · image_picker · ScreenUtil

## Run it
```bash
flutter pub get
flutter run
```

The API code is in [fruit-calorie-api](https://github.com/ahmedmostafa147/fruit-calorie-api). To try the app, run that API and set its address in `lib/presentation/scanning/scanning_screen.dart`.

---
Built by [Ahmed Mustafa](https://github.com/ahmedmostafa147)
