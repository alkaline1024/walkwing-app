# Walkwing

![coverage][coverage_badge]

Walk without waste app

## Project Structure

```tree
lib
├── app
│   ├── bindings
│   │   ├── counter_binding.dart
│   │   ├── home_binding.dart
│   │   └── unknown_route_binding.dart
│   ├── config
│   │   └── app_information.dart
│   ├── controllers
│   │   ├── auth_controller.dart
│   │   ├── counter_controller.dart
│   │   ├── home_controller.dart
│   │   ├── main_controller.dart
│   │   ├── navigation_controller.dart
│   │   └── unknown_route_controller.dart
│   ├── data
│   │   ├── models
│   │   ├── repositories
│   │   └── services
│   ├── middlewares
│   │   └── auth_guard.dart
│   ├── routes
│   │   ├── app_pages.dart
│   │   └── app_routes.dart
│   ├── ui
│   │   ├── layouts
│   │   ├── pages
│   │   ├── theme
│   │   └── widgets
│   └── utils
│       ├── dio_error_helper.dart
│       ├── exception_helper.dart
│       ├── logger.dart
│       └── result.dart
├── bootstrap.dart
├── l10n
│   ├── arb
│   │   ├── app_en.arb
│   │   └── app_th.arb
│   ├── generated
│   │   ├── app_localizations.dart
│   │   ├── app_localizations_en.dart
│   │   └── app_localizations_th.dart
│   └── l10n.dart
├── main.dart
├── main_development.dart
└── main_production.dart
```

### Style Guide

- Feature folders use snake_case
- Class files use snake_case
- Classes use PascalCase
- Variables and methods use camelCase

---

## Getting Started 🚀

This project contains 3 flavors:

- development
- production

To run the desired flavor either use the launch configuration in VSCode/Android Studio or use the following commands:

```sh
# Development
$ flutter run --flavor development --target lib/main_development.dart

# Production
$ flutter run --flavor production --target lib/main_production.dart
```

### Building App Bundle

To build an app bundle for release on Google Play Store:

```sh
# Production
$ flutter build appbundle --flavor production --target lib/main_production.dart --build-number N
```

Replace `N` with the build number for the next release.

**Build Number Guidelines:**

- Each release to Google Play Store requires a **unique, incrementing build number**
- Build numbers **never reset** and must always increase (e.g., 1, 2, 3, 4...)
- **Even if you change the app version (X.Y.Z), the build number (+N) must still be higher than the last released build number**
  - Example ✅: `1.0.1+3` → `1.0.2+4`
  - Example ❌: `1.0.2+1` (reusing/going lower than a previous build number)
- Check your current build number in `pubspec.yaml` under the `version` field (format: `X.Y.Z+N` where N is the build number)
- You can also check your release history on Google Play Console to see the last used build number
- **Do not reuse** previously used build numbers

**Example:**

- Current version in `pubspec.yaml`: `1.0.2+4`
- Next build number should be: `5`

**Running App Bundle (.aab)**

After building the app bundle, you can use [Bundletool](https://github.com/google/bundletool/releases) to generate an installable APK from the `.aab` file for testing:

```sh
$ java -jar bundletool-all-X.XX.X.jar build-apks \
  --bundle=<path-to-your-app>.aab \
  --output=app.apks \
  --mode=universal
```

To install the generated APK on your device, unzip the `app.apks` file and install the APK inside:

```sh
$ unzip app.apks
```

_\*Walkwing works on iOS, Android, Web, and Windows._

---

## Running Tests 🧪

To run all unit and widget tests use the following command:

```sh
flutter test --coverage --test-randomize-ordering-seed random
```

To view the generated coverage report you can use [lcov](https://github.com/linux-test-project/lcov).

```sh
# Generate Coverage Report
$ genhtml coverage/lcov.info -o coverage/

# Open Coverage Report
$ open coverage/index.html
```

---

## Working with Translations 🌐

This project relies on [flutter_localizations][flutter_localizations_link] and follows the [official internationalization guide for Flutter][internationalization_link].

### Adding Strings

1. To add a new localizable string, open the `app_en.arb` file at `lib/l10n/arb/app_en.arb`.

   ```arb
   {
       "@@locale": "en",
       "counterAppBarTitle": "Counter",
       "@counterAppBarTitle": {
           "description": "Text shown in the AppBar of the Counter Page"
       }
   }
   ```

2. Then add a new key/value and description

   ```arb
   {
       "@@locale": "en",
       "counterAppBarTitle": "Counter",
       "@counterAppBarTitle": {
           "description": "Text shown in the AppBar of the Counter Page"
       },
       "helloWorld": "Hello World",
       "@helloWorld": {
           "description": "Hello World Text"
       }
   }
   ```

3. Use the new string

   ```dart
   import 'package:walkwing/l10n/l10n.dart';

   @override
   Widget build(BuildContext context) {
   final l10n = context.l10n;
   return Text(l10n.helloWorld);
   }
   ```

### Adding Supported Locales

Update the `CFBundleLocalizations` array in the `Info.plist` at `ios/Runner/Info.plist` to include the new locale.

```xml
    ...

    <key>CFBundleLocalizations</key>
 <array>
  <string>en</string>
  <string>es</string>
 </array>

    ...
```

update selectable langauge `_languages` in `locale_service.dart`

### Adding Translations

1. For each supported locale, add a new ARB file in `lib/l10n/arb`.

   ```tree
   ├── l10n
   │   ├── arb
   │   │   ├── app_en.arb
   │   │   └── app_es.arb
   ```

2. Add the translated strings to each `.arb` file:

`app_en.arb`

```arb
{
    "@@locale": "en",
    "counterAppBarTitle": "Counter",
    "@counterAppBarTitle": {
        "description": "Text shown in the AppBar of the Counter Page"
    }
}
```

`app_es.arb`

```arb
{
    "@@locale": "es",
    "counterAppBarTitle": "Contador",
    "@counterAppBarTitle": {
        "description": "Texto mostrado en la AppBar de la página del contador"
    }
}
```

### Generating Translations

To use the latest translations changes, you will need to generate them:

1. Generate localizations for the current project:

```sh
flutter gen-l10n --arb-dir="lib/l10n/arb"
```

Alternatively, run `flutter run` and code generation will take place automatically.

---

## Build generated code

```shell
dart run build_runner build --delete-conflicting-outputs
```

[coverage_badge]: coverage_badge.svg
[flutter_localizations_link]: https://api.flutter.dev/flutter/flutter_localizations/flutter_localizations-library.html
[internationalization_link]: https://flutter.dev/docs/development/accessibility-and-localization/internationalization
