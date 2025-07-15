import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:walkwing/app/data/models/geography_entry.dart';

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
        .toList();
    provinces.sort();
    return provinces;
  }

  static List<String> getDistricts(String province) {
    final districts = _entries
        .where(
          (e) => (_useThai ? e.provinceNameTh : e.provinceNameEn) == province,
        )
        .map((e) => _useThai ? e.districtNameTh : e.districtNameEn)
        .toSet()
        .toList();
    districts.sort();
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
        .toList();
    subdistricts.sort();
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
        .toList();
    codes.sort();
    return codes;
  }
}
