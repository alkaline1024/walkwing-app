import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:health/health.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:walkwing/app/controllers/home_controller.dart';
import 'package:walkwing/app/data/repositories/health_repository.dart';
import 'package:walkwing/l10n/l10n.dart';

enum HealthConnectState {
  checking,
  notSupported, // device / OS ไม่รองรับ
  needInstallHC, // Android: ยังไม่มี Health Connect
  needPermission, // มี HC แต่ยังไม่ให้สิทธิ์
  ready, // ดึง step ได้
  error,
}

class HealthConnectPage extends StatefulWidget {
  const HealthConnectPage({super.key});

  @override
  State<HealthConnectPage> createState() => _HealthConnectPageState();
}

class _HealthConnectPageState extends State<HealthConnectPage>
    with WidgetsBindingObserver {
  final Health _health = Health();

  HealthConnectState _state = HealthConnectState.checking;
  String? _error;
  bool _isMinimized = false;

  @override
  void initState() {
    super.initState();
    _checkHealthConnect();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    if (s == AppLifecycleState.hidden) {
      _isMinimized = true;
    } else if (s == AppLifecycleState.resumed && _isMinimized) {
      _isMinimized = false;
      _checkHealthConnect(); // กลับจาก settings / Health Connect
    }
  }

  Future<void> _checkHealthConnect() async {
    setState(() {
      _state = HealthConnectState.checking;
      _error = null;
    });

    try {
      // ---------- iOS ----------
      if (Platform.isIOS) {
        final hasHealthPerm = await _health.hasPermissions(healthDataTypes);
        if (hasHealthPerm! == true) {
          setState(() => _state = HealthConnectState.ready);
        } else {
          setState(() => _state = HealthConnectState.needPermission);
        }
        return;
      }

      // ---------- Android ----------
      // 1) เช็ค Activity Recognition
      final ar = await Permission.activityRecognition.status;
      if (!ar.isGranted) {
        final req = await Permission.activityRecognition.request();
        if (!req.isGranted) {
          setState(() => _state = HealthConnectState.needPermission);
          return;
        }
      }

      // 2) เช็ค Health Connect
      final hasHC = await _health.isHealthConnectAvailable();
      if (!hasHC) {
        setState(() => _state = HealthConnectState.needInstallHC);
        return;
      }

      // 3) เช็ค permission ใน Health Connect
      final hasHCPerm = await _health.hasPermissions(healthDataTypes);
      if (hasHCPerm! == true) {
        setState(() => _state = HealthConnectState.ready);
      } else {
        setState(() => _state = HealthConnectState.needPermission);
      }
    } catch (e) {
      setState(() {
        _state = HealthConnectState.error;
        _error = e.toString();
      });
    }
  }

  Future<void> _requestPermission() async {
    try {
      final granted = await _health.requestAuthorization(healthDataTypes);
      if (!granted &&
          Platform.isAndroid &&
          await _health.isHealthConnectAvailable()) {
        return _health.installHealthConnect();
      }
      await _checkHealthConnect();
    } catch (e) {
      setState(() {
        _state = HealthConnectState.error;
        _error = e.toString();
      });
    }
  }

  Future<void> _installHealthConnect() async {
    await _health.installHealthConnect();
  }

  Future<void> _openSettings() async {
    await openAppSettings();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.healthConnect)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _buildBody(context),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    final l10n = context.l10n;
    switch (_state) {
      case HealthConnectState.checking:
        return const Center(child: CircularProgressIndicator());

      case HealthConnectState.notSupported:
        return _info(
          title: l10n.deviceNotSupported,
          desc: l10n.deviceNotSupportedDescription,
        );

      case HealthConnectState.needInstallHC:
        return _section(
          title: l10n.healthConnectInstallRequired,
          desc: l10n.healthConnectInstallDescription,
          steps: [
            l10n.healthConnectInstallStep1,
            l10n.healthConnectInstallStep2,
            l10n.healthConnectInstallStep3,
            l10n.healthConnectInstallStep4,
          ],
          primary: _button(
            l10n.installHealthConnect,
            _installHealthConnect,
          ),
          secondary: _button(
            l10n.alreadyInstalledTryAgain,
            _checkHealthConnect,
            outlined: true,
          ),
        );

      case HealthConnectState.needPermission:
        return Platform.isIOS
            ? _iosPermission(context)
            : _androidPermission(context);

      case HealthConnectState.ready:
        return _section(
          title: l10n.healthConnectSetupSuccess,
          desc: l10n.healthConnectSetupSuccessDescription,
          primary: _button(
            l10n.getStarted,
            () => Get.back(result: true),
          ),
        );

      case HealthConnectState.error:
        return _info(
          title: l10n.errorOccur,
          desc: _error ?? l10n.unknownError,
        );
    }
  }

  // ---------- UI Blocks ----------

  Widget _androidPermission(BuildContext context) {
    final l10n = context.l10n;
    return _section(
      title: l10n.androidHealthPermissionRequired,
      desc: l10n.androidHealthPermissionDescription,
      steps: [
        l10n.androidHealthPermissionStep1,
        l10n.androidHealthPermissionStep2,
        l10n.androidHealthPermissionStep3,
        l10n.androidHealthPermissionStep4,
      ],
      primary: _button(l10n.requestPermission, _requestPermission),
      secondary: _button(
        l10n.openSettings,
        _openSettings,
        outlined: true,
      ),
    );
  }

  Widget _iosPermission(BuildContext context) {
    final l10n = context.l10n;
    return _section(
      title: l10n.iosHealthPermissionRequired,
      desc: l10n.iosHealthPermissionDescription,
      steps: [
        l10n.iosHealthPermissionStep1,
        l10n.iosHealthPermissionStep2,
        l10n.iosHealthPermissionStep3,
        l10n.iosHealthPermissionStep4,
      ],
      primary: _button(l10n.requestPermission, _requestPermission),
      secondary: _button(
        l10n.openSettings,
        _openSettings,
        outlined: true,
      ),
    );
  }

  Widget _section({
    required String title,
    required String desc,
    List<String>? steps,
    Widget? primary,
    Widget? secondary,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        Text(desc),
        if (steps != null) ...[
          const SizedBox(height: 12),
          ...steps.map((s) => Text('• $s')),
        ],
        const Spacer(),
        if (primary != null) primary,
        if (secondary != null) ...[
          const SizedBox(height: 8),
          secondary,
        ],
      ],
    );
  }

  Widget _info({required String title, required String desc}) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(desc, textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _button(String text, VoidCallback onTap, {bool outlined = false}) {
    return SizedBox(
      width: double.infinity,
      child: outlined
          ? OutlinedButton(onPressed: onTap, child: Text(text))
          : ElevatedButton(onPressed: onTap, child: Text(text)),
    );
  }
}
