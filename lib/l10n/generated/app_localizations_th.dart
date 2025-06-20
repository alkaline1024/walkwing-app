// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get annoymousName => 'สมชาย';

  @override
  String get counterAppBarTitle => 'นับเลข';

  @override
  String greeting(String name) {
    return 'สวัสดี, $name!';
  }

  @override
  String get login => 'เข้าสู่ระบบ';
}
