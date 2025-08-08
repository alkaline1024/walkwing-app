// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get annoymousName => '张三';

  @override
  String get counterAppBarTitle => '计数器';

  @override
  String greeting(String name) {
    return '你好，$name!';
  }

  @override
  String get login => '登录';
}
