import 'package:get/get.dart';
import 'package:walkwing/app/controllers/health_controller.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/utils/result.dart';

class HomeController extends GetxController {
  HomeController({
    required HealthController healthController,
    required UserRepository userRepository,
  })  : _healthController = healthController,
        _userRepository = userRepository;

  final HealthController _healthController;
  final UserRepository _userRepository;

  final username = ''.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    await fetchAll();
  }

  Future<void> fetchAll() async {
    await _fetchTotalSteps();
    await _fetchUserInfo();
  }

  Future<void> _fetchTotalSteps() async {
    await _healthController.fetchTotalSteps();
  }

  Future<void> _fetchUserInfo() async {
    final result = await _userRepository.fetchUserInfo();
    if (result is Ok) {
      username.value = _userRepository.user!.username.toString();
    }
  }
}
