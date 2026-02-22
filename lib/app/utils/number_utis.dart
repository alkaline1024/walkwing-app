import 'package:intl/intl.dart';

/// formatNumberSmart
/// - รองรับ int/double/num/String/null
/// - ใส่ comma ตาม locale (default th-TH)
/// - ถ้าเป็นทศนิยม จำกัดทศนิยมไม่เกิน [maxDecimal]
/// - parse ไม่ได้/เป็น null คืน [fallback]
/// ตัวอย่างการใช้งาน
/// ```dart
/// formatNumberSmart(1000);          // "1,000"
/// formatNumberSmart(1234.56);       // "1,234.56"
/// formatNumberSmart("1,234.50");    // "1,234.5"
/// formatNumberSmart(null);          // "-"
/// formatNumberSmart("abc");         // "-"
/// formatNumberSmart(12.3456, maxDecimal: 3); // "12.346"
/// ```
String formatNumber(
  dynamic value, {
  String locale = 'th-TH',
  int maxDecimal = 2,
  String fallback = '-',
}) {
  if (value == null) return fallback;

  num? n;
  if (value is num) {
    n = value;
  } else if (value is String) {
    n = num.tryParse(value.replaceAll(',', '').trim());
  }
  if (n == null) return fallback;

  final formatter = NumberFormat.decimalPattern(locale);
  if (n is double && n % 1 != 0) {
    formatter.maximumFractionDigits = maxDecimal;
  }

  return formatter.format(n);
}

String formatInt(dynamic value, {String fallback = '-'}) {
  return formatNumber(value, maxDecimal: 0, fallback: fallback);
}

String formatWalkWingPoint(dynamic value, {String fallback = '-'}) {
  return formatInt(value, fallback: fallback);
}

String formatCarbonPoint(dynamic value, {String fallback = '-'}) {
  return formatNumber(value, maxDecimal: 1, fallback: fallback);
}

String formatNumberCompact(dynamic value, {String fallback = '-'}) {
  if (value == null) return fallback;

  num? n;
  if (value is num) {
    n = value;
  } else if (value is String) {
    n = num.tryParse(value.replaceAll(',', '').trim());
  }
  if (n == null) return fallback;

  if (n >= 1000) {
    final formatter = NumberFormat.compact(locale: 'en_US');
    return formatter.format(n).replaceAll('K', 'k');
  }

  return formatNumber(n, maxDecimal: 2, fallback: fallback);
}

String formatStangToBaht(dynamic value, {String fallback = '-'}) {
  if (value == null) return fallback;

  num? n;
  if (value is num) {
    n = value;
  } else if (value is String) {
    n = num.tryParse(value.replaceAll(',', '').trim());
  }
  if (n == null) return fallback;

  final formatter = NumberFormat.decimalPattern('th-TH');
  formatter.maximumFractionDigits = 2;

  return formatter.format(n / 100);
}
