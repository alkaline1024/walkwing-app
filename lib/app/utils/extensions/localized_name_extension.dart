import 'package:get/get.dart';

extension LocalizedNameExtension on Object {
  String getLocalizedName() {
    if (this is Map<String, dynamic>) {
      final map = this as Map<String, dynamic>;
      final locale = Get.locale?.languageCode ?? 'en';

      // Try to get the localized name based on device locale
      String? localizedName;
      switch (locale) {
        case 'th':
          localizedName = map['th']?.toString();
        case 'zh':
          localizedName = map['zh']?.toString();
        case 'ms':
          localizedName = map['ms']?.toString();
        case 'en':
        default:
          localizedName = map['en']?.toString();
      }
      // Fallback to English if localized name is not available
      if (localizedName != null && localizedName.isNotEmpty) {
        return localizedName;
      }
      return map['en']?.toString() ?? '';
    }

    // Fallback to string representation
    return toString();
  }

  String getLocalizedNameByLocale(String locale) {
    if (this is Map<String, dynamic>) {
      final map = this as Map<String, dynamic>;

      switch (locale) {
        case 'th':
          return map['th']?.toString() ?? map['en']?.toString() ?? '';
        case 'zh':
          return map['zh']?.toString() ?? map['en']?.toString() ?? '';
        case 'ms':
          return map['ms']?.toString() ?? map['en']?.toString() ?? '';
        case 'en':
        default:
          return map['en']?.toString() ?? '';
      }
    }

    return toString();
  }
}
