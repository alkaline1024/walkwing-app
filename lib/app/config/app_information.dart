import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:logger/logger.dart';

class AppInformation {
  static const name = 'walkwing';
  static const title = 'Walkwing';
  static String get apiURI =>
      dotenv.get('API_URI', fallback: 'http://localhost:8080');
  static const appIdAndroid = '';
  static const appIdIos = '';
  static const genderList = ['Male', 'Female', 'Other'];

  // Environment-based log level
  static Level get logLevel {
    if (isDevelopment) {
      return Level.trace; // Verbose logging for development
    } else {
      return Level.warning; // Minimal logging for production
    }
  }

  static const String appFlavor =
      String.fromEnvironment('FLUTTER_APP_FLAVOR') != ''
          ? String.fromEnvironment('FLUTTER_APP_FLAVOR')
          : 'production';
  static bool get isDevelopment => appFlavor.toLowerCase() == 'development';

  // Feature flag for registration page debug mode (auto-fill form)
  static bool get enableRegistrationDebugMode =>
      dotenv
          .get('ENABLE_REGISTRATION_DEBUG_MODE', fallback: 'false')
          .toLowerCase() ==
      'true';
}
