import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class AppInformation {
  static const name = 'walkwing';
  static const title = 'Walkwing';
  static const apiURI = 'http://localhost:8080/api/v1';
  static const appIdAndroid = '';
  static const appIdIos = '';
  static const masterAdminEmail = '';
  static const googleMapsKey = '';
  static const googleMapsKeyURL = '';
  static const logLevel = Level.debug;
  static Dio dio = Dio(BaseOptions(baseUrl: apiURI));
}
