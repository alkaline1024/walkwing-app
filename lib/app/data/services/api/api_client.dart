import 'package:walkwing/app/data/services/api/walkwing_api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';

/// Refactored ApiClient using Chopper and Walkwingapi singleton
class ApiClient {
  factory ApiClient() {
    return _instance;
  }

  ApiClient._internal() {
    api = WalkwingApiClient().api;
  }
  static final ApiClient _instance = ApiClient._internal();
  late final Walkwingapi api;
}
