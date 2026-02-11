import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

/// Utility class for date formatting operations
class DateFormatter {
  /// Formats a date in a localized format (e.g., "15 January 2024" or "15 มกราคม 2567")
  ///
  /// The format automatically adapts to the current app locale:
  /// - English: "15 January 2024"
  /// - Thai: "15 มกราคม 2567"
  static String formatLocalizedDate(DateTime date) {
    final locale = Get.locale ?? const Locale('en');
    return DateFormat('d MMMM yyyy', locale.languageCode).format(date);
  }

  /// Formats a date with day name (e.g., "Monday, 15 January 2024")
  static String formatDateWithDay(DateTime date) {
    final locale = Get.locale ?? const Locale('en');
    return DateFormat('EEEE, d MMMM yyyy', locale.languageCode).format(date);
  }

  /// Formats a date in short format (e.g., "15 Jan 2024")
  static String formatShortDate(DateTime date) {
    final locale = Get.locale ?? const Locale('en');
    return DateFormat('d MMM yyyy', locale.languageCode).format(date);
  }

  /// Formats a date for API calls (e.g., "2024-01-15")
  static String formatApiDate(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  /// Formats a date with time (e.g., "15/01/2024 14:30")
  static String formatDateWithTime(DateTime date) {
    final locale = Get.locale ?? const Locale('en');
    return DateFormat('d/MM/yyyy HH:mm', locale.languageCode).format(date);
  }

  /// Formats a date range in short format (e.g., "10/01 - 24/01")
  static String formatDateRange(DateTime start, DateTime end) {
    final dateFormat = DateFormat('dd/MM');
    return '${dateFormat.format(start)} - ${dateFormat.format(end)}';
  }

  /// Is between two dates (inclusive)
  static bool isBetween(DateTime date, DateTime start, DateTime end) {
    return date.isAtSameMomentAs(start) ||
        date.isAtSameMomentAs(end) ||
        (date.isAfter(start) && date.isBefore(end));
  }
}
