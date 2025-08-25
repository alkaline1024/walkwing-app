import 'package:get/get.dart';
import 'package:walkwing/app/data/models/gashapon_model.dart';
import 'package:walkwing/app/data/repositories/gashapon_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class GashaponMachineController extends GetxController {
  GashaponMachineController(
      {required GashaponRepository gashaponRepository,
      required WalletRepository walletRepository})
      : _gashaponRepository = gashaponRepository,
        _walletRepository = walletRepository;

  final GashaponRepository _gashaponRepository;
  final WalletRepository _walletRepository;

  // Reactive state
  final RxBool isLoading = false.obs;
  final RxnString error = RxnString();

  final RxInt userBalance = 0.obs;

  final RxList<GashaponMachineModel> gashaponMachines =
      <GashaponMachineModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    isLoading.value = true;
    await Future.wait([
      _loadUserBalance(),
      loadGashaponMachines(),
    ]);
    isLoading.value = false;
  }

  Future<void> _loadUserBalance() async {
    try {
      final result = await _walletRepository.fetchWalletBalance();

      switch (result) {
        case Ok():
          userBalance.value = result.value.coins;
        case Error():
          logger.e('Failed to load user balance: ${result.error}');
          userBalance.value = 0;
      }
    } catch (e) {
      logger.e('Error loading user balance', error: e);
      userBalance.value = 0;
    }
  }

  Future<void> loadGashaponMachines() async {
    isLoading.value = true;
    try {
      final result = await _gashaponRepository.getGashaponMachines();

      switch (result) {
        case Ok():
          gashaponMachines.value =
              result.value.map((machine) => machine.copyWith()).toList();
          logger.d('Loaded gashapon machines: $gashaponMachines');
          error.value = null;
        case Error():
          error.value = result.error.toString();
          logger.e('Failed to load gashapon machines: ${result.error}');
      }
    } catch (e) {
      error.value = e.toString();
      logger.e('Error loading gashapon machines', error: e);
    } finally {
      isLoading.value = false;
    }
  }

  void navigateToGashaponMachineDetail(GashaponMachineModel gashaponMachine) {
    Get.toNamed(
      AppRoutes.GASHAPON_MACHINE_DETAIL,
      arguments: gashaponMachine,
    );
  }
}
