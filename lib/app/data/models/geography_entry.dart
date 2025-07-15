import 'package:freezed_annotation/freezed_annotation.dart';

part 'geography_entry.freezed.dart';
part 'geography_entry.g.dart';

@freezed
abstract class GeographyEntry with _$GeographyEntry {
  const factory GeographyEntry({
    required int id,
    required int provinceCode,
    required String provinceNameEn,
    required String provinceNameTh,
    required int districtCode,
    required String districtNameEn,
    required String districtNameTh,
    required int subdistrictCode,
    required String subdistrictNameEn,
    required String subdistrictNameTh,
    required int postalCode,
  }) = _GeographyEntry;

  factory GeographyEntry.fromJson(Map<String, dynamic> json) =>
      _$GeographyEntryFromJson(json);
}
