import 'package:get/get.dart';
import 'package:walkwing/app/data/models/backpack_models.dart';
import 'package:walkwing/app/data/models/gashapon_model.dart';
import 'package:walkwing/app/data/repositories/gashapon_repository.dart';
import 'package:walkwing/app/data/repositories/wallet_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class GashaponMachineDetailController extends GetxController {
  GashaponMachineDetailController({
    required GashaponRepository gashaponRepository,
    required WalletRepository walletRepository,
  })  : _gashaponRepository = gashaponRepository,
        _walletRepository = walletRepository;

  final GashaponRepository _gashaponRepository;
  final WalletRepository _walletRepository;

  // Reactive state
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  final RxInt userPointBalance = 0.obs;
  final RxDouble userCarbonBalance = 0.0.obs;
  final RxBool isRolling = false.obs;

  final RxList<GashaponRewardModel> gashaponRewards =
      <GashaponRewardModel>[].obs;

  final Rxn<BackpackGashaponRewardModel> lastRolledRewardItem =
      Rxn<BackpackGashaponRewardModel>();
  GashaponMachineModel? gashaponMachine;

  @override
  void onInit() {
    super.onInit();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    try {
      isLoading.value = true;

      // Get gashapon machine from arguments
      gashaponMachine = Get.arguments as GashaponMachineModel?;
      logger.d('gashaponMachine: $gashaponMachine');

      if (gashaponMachine == null) {
        logger.e('Gashapon machine not found in arguments');
        return;
      }

      // Load user balance
      await _loadUserBalance();
      // Load gashapon rewards
      await _loadGashaponRewards();
    } catch (e) {
      logger.e('Error loading initial data', error: e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadUserBalance() async {
    try {
      final result = await _walletRepository.fetchWalletBalance();

      switch (result) {
        case Ok():
          userPointBalance.value = result.value.point;
          userCarbonBalance.value = result.value.carbonPoint;
        case Error():
          logger.e('Failed to load user balance: ${result.error}');
          userPointBalance.value = 0;
          userCarbonBalance.value = 0;
      }
    } catch (e) {
      logger.e('Error loading user balance', error: e);
      userPointBalance.value = 0;
      userCarbonBalance.value = 0;
    }
  }

  Future<void> _loadGashaponRewards() async {
    try {
      final result = await _gashaponRepository
          .getGashaponRewardsByGashaponMachineId(gashaponMachine!.id);
      switch (result) {
        case Ok():
          gashaponRewards.value = result.value;
          logger.d(
            'Loaded ${gashaponRewards.length} gashapon rewards for gashapon machine ${gashaponMachine!.id}',
          );
          error.value = '';
        case Error():
          logger.e('Failed to load gashapon rewards: ${result.error}');
          error.value = result.error.toString();
          gashaponRewards.value = [];
      }
    } catch (e) {
      error.value = e.toString();
      logger.e('Error loading gashapon rewards', error: e);
    }
  }

  Future<Result<bool>> rollGashaponMachine() async {
    isRolling.value = true;

    final result = await _gashaponRepository.rollGashaponMachine(
      gashaponMachineId: gashaponMachine!.id,
    );

    isRolling.value = false;
    switch (result) {
      case Ok():
        logger.d('Gashapon machine rolled successfully');
        lastRolledRewardItem.value = result.value;
        return const Result.ok(true);
      case Error():
        logger.e('Failed to roll gashapon machine: ${result.error}');
        return Result.error(result.error);
    }
  }

  Future<void> onUseNow() async {
    Get.back();
    await Get.toNamed(
      AppRoutes.BACKPACK_REWARD_DETAIL,
      arguments: lastRolledRewardItem.value,
    );
  }

  // Getters for UI
  bool get canRoll =>
      gashaponMachine != null &&
      (userPointBalance.value >= gashaponMachinePoint &&
          userCarbonBalance.value >= gashaponMachineCarbonPoint);
  String get gashaponMachineName => gashaponMachine?.name ?? 'Gashapon Name';
  int get gashaponMachinePoint => gashaponMachine?.price ?? 0;
  double get gashaponMachineCarbonPoint => gashaponMachine?.carbonPrice ?? 0;
  int get gashaponMachinePurchaseLimit => gashaponMachine?.purchaseLimit ?? 0;
}
