import 'dart:async';
import 'dart:io';

import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:health_sports/health_sports.dart';

enum _ScanState { checking, bluetoothOff, scanning, done }

class BluetoothSearchScreen extends StatefulWidget {
  const BluetoothSearchScreen({
    required this.router,
    super.key,
  });

  final BluetoothSearchRouter router;

  @override
  State<BluetoothSearchScreen> createState() => _BluetoothSearchScreenState();
}

class _BluetoothSearchScreenState extends State<BluetoothSearchScreen> {
  _ScanState _scanState = _ScanState.checking;
  // BLE devices found during scan (not including Apple — always shown)
  final Set<String> _foundDeviceTypes = {};
  StreamSubscription<BluetoothAdapterState>? _adapterSub;
  StreamSubscription<List<ScanResult>>? _scanResultSub;

  @override
  void initState() {
    super.initState();
    _startScanFlow();
  }

  @override
  void dispose() {
    _adapterSub?.cancel();
    _scanResultSub?.cancel();
    FlutterBluePlus.stopScan();
    super.dispose();
  }

  Future<void> _startScanFlow() async {
    setState(() {
      _scanState = _ScanState.checking;
      _foundDeviceTypes.clear();
    });

    final adapterState = await FlutterBluePlus.adapterState.first;
    if (!mounted) return;

    if (adapterState == BluetoothAdapterState.on) {
      await _doScan();
    } else {
      setState(() => _scanState = _ScanState.bluetoothOff);
      _adapterSub?.cancel();
      _adapterSub = FlutterBluePlus.adapterState.listen((state) {
        if (state == BluetoothAdapterState.on && mounted) {
          _adapterSub?.cancel();
          _doScan();
        }
      });
    }
  }

  Future<void> _doScan() async {
    if (!mounted) return;
    setState(() => _scanState = _ScanState.scanning);

    // Stop any running scan so we get fresh results on re-scan
    try {
      await FlutterBluePlus.stopScan();
    } catch (_) {}

    _scanResultSub?.cancel();
    _scanResultSub = FlutterBluePlus.scanResults.listen((results) {
      bool changed = false;
      for (final r in results) {
        final name = r.device.platformName.toLowerCase();
        if (name.contains('whoop') && _foundDeviceTypes.add('whoop')) {
          changed = true;
        }
        if (name.contains('garmin') && _foundDeviceTypes.add('garmin')) {
          changed = true;
        }
      }
      if (changed && mounted) setState(() {});
    });

    try {
      await FlutterBluePlus.startScan(timeout: const Duration(seconds: 5));
    } catch (_) {}

    _scanResultSub?.cancel();
    if (mounted) setState(() => _scanState = _ScanState.done);
  }

  void _enableBluetooth() {
    if (Platform.isAndroid) {
      FlutterBluePlus.turnOn();
    } else {
      final locale = context.healthLocale;
      showDialog<void>(
        context: context,
        builder: (_) => AlertDialog(
          title: Text(locale.bluetoothDisabled),
          content: Text(locale.enableBluetoothInSettings),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(locale.ok),
            ),
          ],
        ),
      );
    }
  }

  Future<void> _pairDevice(String deviceType) async {
    final result = await widget.router.navigateToBluetoothPairing(
      context,
      deviceType,
    );
    if (result != null && mounted) {
      widget.router.backWithResult(context, result); // ignore: use_build_context_synchronously
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final image = Assets.images;
    final icon = Assets.icons;
    final locale = context.healthLocale;
    final textStyle = context.themes.textStyles;

    final isScanning = _scanState == _ScanState.scanning ||
        _scanState == _ScanState.checking;

    return Scaffold(
      backgroundColor: color.bgColors.bgWhite,
      body: Stack(
        children: [
          Positioned(
            bottom: 15,
            top: -5,
            right: -5,
            left: 0,
            child: image.bgRightEllipse.image(fit: BoxFit.cover),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MainTopBar(
                  onBackPressed: () => widget.router.back(context),
                  title: locale.health,
                  icon: Padding(
                    padding: EdgeInsets.all(17),
                    child: icon.workNotificationRed.svg(
                      width: 18.w,
                      height: 18.h,
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.only(
                      top: 28.h,
                      bottom: 40.h,
                      left: 24.w,
                      right: 24.w,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(bottom: 28.h),
                          child: image.searchHealth.image(
                            width: 94.w,
                            height: 94.h,
                          ),
                        ),

                        // ── Bluetooth disabled ────────────────────────────
                        if (_scanState == _ScanState.bluetoothOff) ...[
                          Padding(
                            padding: EdgeInsets.only(bottom: 13.h),
                            child: Text(
                              locale.bluetoothDisabled,
                              style: textStyle.body.cDSBBody24,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(bottom: 28.h),
                            child: Text(
                              locale.enableBluetoothInSettings,
                              style: textStyle.body.sfRBody14.copyWith(
                                color: color.textColors.textBlack
                                    .withValues(alpha: 0.6),
                                height: 20 / 14,
                              ),
                            ),
                          ),
                          Center(
                            child: GestureDetector(
                              onTap: _enableBluetooth,
                              child: Text(
                                locale.enableBluetooth,
                                style: textStyle.body.cDMBody16.copyWith(
                                  color: color.textColors.textBrand900,
                                  fontSize: 18.sp,
                                ),
                              ),
                            ),
                          ),

                        // ── Scanning / results ────────────────────────────
                        ] else ...[
                          Padding(
                            padding: EdgeInsets.only(bottom: 13.h),
                            child: Text(
                              locale.lookingForDevices,
                              style: textStyle.body.cDSBBody24,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(bottom: 35.h),
                            child: Text(
                              locale.exploreNature,
                              style: textStyle.body.sfRBody14.copyWith(
                                color: color.textColors.textBlack
                                    .withValues(alpha: 0.6),
                                height: 20 / 14,
                              ),
                            ),
                          ),

                          // "Available devices" label
                          Padding(
                            padding: EdgeInsets.only(bottom: 20.h),
                            child: Text(
                              locale.availableDevices,
                              style: textStyle.body.sfRBody14.copyWith(
                                color: color.textColors.textBlack
                                    .withValues(alpha: 0.6),
                              ),
                            ),
                          ),

                          // Circular loader while scanning
                          if (isScanning)
                            Center(
                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 24.h),
                                child: SizedBox(
                                  width: 36.w,
                                  height: 36.h,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 3,
                                    color: color.textColors.textBrand900,
                                  ),
                                ),
                              ),
                            )

                          // Results
                          else ...[
                            GridView.count(
                              crossAxisCount: 2,
                              shrinkWrap: true,
                              crossAxisSpacing: 6.w,
                              mainAxisSpacing: 6.h,
                              childAspectRatio: 170 / 159,
                              physics: const NeverScrollableScrollPhysics(),
                              children: [
                                if (_foundDeviceTypes.contains('whoop'))
                                  BlueContainer(
                                    image: image.whoopExpandd.image(
                                      width: 113.w,
                                      height: 30.h,
                                      fit: BoxFit.contain,
                                    ),
                                    onTap: () => _pairDevice('whoop'),
                                    title: locale.whoopFitness,
                                    actionTitle: 'Pair',
                                  ),
                                if (_foundDeviceTypes.contains('garmin'))
                                  BlueContainer(
                                    image: image.garminImage.image(
                                      width: 113.w,
                                      height: 30.h,
                                      fit: BoxFit.contain,
                                    ),
                                    onTap: () => _pairDevice('garmin'),
                                    title: locale.garminHealth,
                                    actionTitle: 'Pair',
                                  ),
                                // Apple Health — iOS only
                                if (Platform.isIOS)
                                  BlueContainer(
                                    image: image.appleImage.image(
                                      width: 30.w,
                                      height: 30.h,
                                      fit: BoxFit.contain,
                                    ),
                                    title: locale.appleHealth,
                                    actionTitle: 'Connected',
                                  ),
                              ],
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 21.h),
                              child: Center(
                                child: GestureDetector(
                                  onTap: _startScanFlow,
                                  child: Text(
                                    locale.scanAgain,
                                    style: textStyle.body.cDMBody16.copyWith(
                                      color: color.textColors.textBrand900,
                                      fontSize: 18.sp,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
