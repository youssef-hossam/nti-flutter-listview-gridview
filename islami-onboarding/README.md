# Islami · Onboarding & Splash (17 Dec 2026)

The first screens of the **Islami** app: a native **splash screen** and a 3-page **onboarding** built with the `introduction_screen` package.

## What we learned

| Topic | Where |
|---|---|
| Using packages from pub.dev (`flutter pub add`) | `pubspec.yaml` |
| Native splash screen (Android 12+ included) with `flutter_native_splash` | `flutter_native_splash.yaml` |
| Assets: registering `assets/images/` and showing them with `Image.asset` | `pubspec.yaml`, `on_boarding_view.dart` |
| Onboarding pages with `IntroductionScreen` + `PageViewModel` | `on_boarding_view.dart` |
| Customizing the dots (`DotsDecorator`), back / done buttons, global header | `on_boarding_view.dart` |
| A model class to hold page data | `page_view_model_wrapper.dart` |
| One builder function that designs every page the same way | `page_view_model_widget.dart` |
| Feature-first folders: `lib/features/<feature>/` | `lib/` |

## Packages

| Package | Why |
|---|---|
| [`introduction_screen`](https://pub.dev/packages/introduction_screen) | Ready-made onboarding: pages, dots, skip / next / done |
| [`flutter_native_splash`](https://pub.dev/packages/flutter_native_splash) | Generates the native splash for Android, iOS and web from one YAML file |

## How to run

```bash
cd islami-onboarding
flutter create .                          # first time only: generates android/ios/web
flutter pub get
dart run flutter_native_splash:create     # generates the splash screen
flutter run
```

## Files

```
lib/
  main.dart                                  # MaterialApp → OnBoardingView
  features/on_boarding.dart/
    on_boarding_view.dart                    # IntroductionScreen setup
    page_view_model_widget.dart              # builds one PageViewModel
    page_view_model_wrapper.dart             # model: title, body, imagePath
assets/images/                               # logo, header, splash & intro images
flutter_native_splash.yaml                   # splash config (#212121 + logo)
```

## ⚠️ Notes before running

- Page 3 uses `assets/images/itro_three.png`, which isn't in `assets/images/` yet. Add the image, or point page 3 to one of the existing images (for example `itro_one (4).png`), otherwise page 3 shows an error.
- File names with spaces and brackets (`itro_one (1).png`) work, but `intro_one.png` is safer. Same for the folder `on_boarding.dart/`: a folder name normally has no `.dart` (`on_boarding/`).
- `onDone` is empty: the next step is navigating to the home screen with `Navigator.pushReplacement`, so the user can't go back to onboarding.

## 💪 Challenges

1. Add the missing `itro_three.png` and make all 3 pages work.
2. Make **Done** open a `HomeView` with `Navigator.pushReplacement`.
3. Show onboarding only the first time: save a `bool` with `shared_preferences` and check it in `main()`.
4. Add a **Skip** button (`showSkipButton: true`, `skip: Text('Skip')`).
5. Make the body text smaller (25 is big for a phone) and center it.

Made with 💙 by Youssef Hadwa · Timor for the NTI Flutter 2026 course.
