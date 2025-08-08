import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// Persists and restores application locale.
class LocaleService {
  LocaleService._();

  static final LocaleService instance = LocaleService._();

  final GetStorage _getStorage = GetStorage();
  static const String _storageKey = 'APP_LOCALE_CODE';

  // Supported languages exposed to UI
  final List<LanguageOption> _languages = [
    LanguageOption(
      code: 'en',
      name: 'English (US)',
      flag: '🇺🇸',
      isAvailable: true,
    ),
    LanguageOption(
      code: 'th',
      name: 'ภาษาไทย',
      flag: '🇹🇭',
      isAvailable: true,
    ),
    LanguageOption(
      code: 'zh',
      name: '简体中文',
      flag: '🇨🇳',
      isAvailable: false,
    ),
  ];

  List<LanguageOption> get languages => List.unmodifiable(_languages);

  /// Returns the stored locale or defaults to English (US).
  Locale get locale {
    final code = _getStorage.read<String>(_storageKey);
    return _codeToLocale(code);
  }

  /// Updates the app locale by language [code] and persists it.
  void updateLocaleByCode(String code) {
    final normalized = _normalizeCode(code);
    _getStorage.write(_storageKey, normalized);
    Get.updateLocale(_codeToLocale(normalized));
  }

  /// Converts a language code (optionally with region) to a Locale.
  /// Examples: 'en' -> Locale('en'), 'zh-CN' -> Locale('zh','CN'), 'pt_BR' -> Locale('pt','BR')
  Locale _codeToLocale(String? code) {
    if (code == null || code.trim().isEmpty) {
      return const Locale('en');
    }
    final normalized = _normalizeCode(code);
    final parts = normalized.split('-');
    if (parts.length >= 2 && parts[1].isNotEmpty) {
      return Locale(parts[0], parts[1]);
    }
    return Locale(parts[0]);
  }

  /// Normalizes a language code to BCP-47-like form: 'en', 'zh-CN', 'pt-BR'
  String _normalizeCode(String code) {
    final trimmed = code.trim();
    if (trimmed.isEmpty) return 'en';
    final delimiter =
        trimmed.contains('-') ? '-' : (trimmed.contains('_') ? '_' : '');
    if (delimiter.isEmpty) {
      return trimmed.toLowerCase();
    }
    final parts = trimmed.split(RegExp('[-_]'));
    final language = parts.first.toLowerCase();
    final region =
        parts.length > 1 && parts[1].isNotEmpty ? parts[1].toUpperCase() : null;
    return region == null ? language : '$language-$region';
  }
}

class LanguageOption {
  LanguageOption({
    required this.code,
    required this.name,
    required this.flag,
    required this.isAvailable,
  });

  final String code;
  final String name;
  final String flag;
  final bool isAvailable;
}
