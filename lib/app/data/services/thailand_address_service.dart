import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:walkwing/app/data/models/geography_entry.dart';

enum AddressLang { en, th }

class ProvinceOption {
  ProvinceOption({
    required this.label,
    required this.value,
  });
  final String label;
  final String value;
}

class ThailandAddressService {
  static List<GeographyEntry> _entries = [];
  static bool _useThai = false;

  static Future<void> load({bool useThai = false}) async {
    _useThai = useThai;
    final data = await rootBundle.loadString('assets/thailand/geography.json');
    final jsonList = json.decode(data) as List<dynamic>;
    _entries = jsonList
        .map((e) => GeographyEntry.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static List<String> getProvinces() {
    final provinces = _entries
        .map((e) => _useThai ? e.provinceNameTh : e.provinceNameEn)
        .toSet()
        .toList()
      ..sort();
    return provinces;
  }

  static List<ProvinceOption> getProvinceOptions({
    AddressLang lang = AddressLang.en,
  }) {
    // map province { code: ProvinceOption } to avoid duplicates
    final Map<int, ProvinceOption> provinceMap = {};
    for (final entry in _entries) {
      final code = entry.provinceCode;
      final name =
          lang == AddressLang.th ? entry.provinceNameTh : entry.provinceNameEn;

      provinceMap[code] = ProvinceOption(
        label: name,
        value: entry.provinceNameEn, // use province English name as value
      );
    }
    final options = provinceMap.values.toList()
      ..sort((a, b) => a.label.compareTo(b.label));
    return options;
  }

  static List<String> getDistricts(String province) {
    final districts = _entries
        .where(
          (e) => (_useThai ? e.provinceNameTh : e.provinceNameEn) == province,
        )
        .map((e) => _useThai ? e.districtNameTh : e.districtNameEn)
        .toSet()
        .toList()
      ..sort();
    return districts;
  }

  static List<String> getSubdistricts(String province, String district) {
    final subdistricts = _entries
        .where(
          (e) =>
              (_useThai ? e.provinceNameTh : e.provinceNameEn) == province &&
              (_useThai ? e.districtNameTh : e.districtNameEn) == district,
        )
        .map((e) => _useThai ? e.subdistrictNameTh : e.subdistrictNameEn)
        .toSet()
        .toList()
      ..sort();
    return subdistricts;
  }

  static List<String> getPostalCodes(
    String province,
    String district,
    String subdistrict,
  ) {
    final codes = _entries
        .where(
          (e) =>
              (_useThai ? e.provinceNameTh : e.provinceNameEn) == province &&
              (_useThai ? e.districtNameTh : e.districtNameEn) == district &&
              (_useThai ? e.subdistrictNameTh : e.subdistrictNameEn) ==
                  subdistrict,
        )
        .map((e) => e.postalCode.toString())
        .toSet()
        .toList()
      ..sort();
    return codes;
  }
}
