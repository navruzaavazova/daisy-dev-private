import 'dart:io';

import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/bluetooth/data/bluetooth_service.dart';
import 'package:health_sports/bluetooth/domain/scanned_device.dart';
import 'package:health_sports/health_sports.dart';

class BluetoothSearchScreen extends StatelessWidget {
  const BluetoothSearchScreen({
    required this.router,
    super.key,
  });

  final BluetoothSearchRouter router;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BluetoothConnectionBloc(
        bluetoothService: FlutterBluePlusService(),
      )..add(const StartScan()),
      child: _BluetoothSearchBody(router: router),
    );
  }
}

class _BluetoothSearchBody extends StatelessWidget {
  const _BluetoothSearchBody({required this.router});

  final BluetoothSearchRouter router;

  void _showEnableBluetoothDialog(BuildContext context) {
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

  void _onBack(BuildContext context, BluetoothScanState state) {
    final bloc = context.read<BluetoothConnectionBloc>();

    final connectedEntry = state.connectionStatuses.entries
        .where((e) => e.value == BleConnectionStatus.connected)
        .firstOrNull;

    if (connectedEntry != null) {
      final device =
          state.devices.where((d) => d.id == connectedEntry.key).firstOrNull;
      if (device != null) {
        // Pass the full display name so HealthConnectionScreen can show it.
        // Image is determined from the name (contains 'whoop', 'garmin', etc.)
        router.backWithResult(context, device.displayName);
        return;
      }
    }

    // User had a connection this session but disconnected everything —
    // signal empty string so HealthConnectionScreen clears the image.
    if (bloc.hadSuccessfulConnection) {
      router.backWithResult(context, '');
      return;
    }

    router.back(context);
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final image = Assets.images;
    final icon = Assets.icons;
    final locale = context.healthLocale;
    final textStyle = context.themes.textStyles;

    return BlocConsumer<BluetoothConnectionBloc, BluetoothScanState>(
      listenWhen: (prev, curr) =>
          curr.connectionError != null &&
          curr.connectionError != prev.connectionError,
      listener: (context, state) {
        if (state.phase == ScanPhase.bluetoothOff && Platform.isIOS) {
          _showEnableBluetoothDialog(context);
          return;
        }
        if (state.connectionError != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.connectionError!),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      builder: (context, state) {
        final bloc = context.read<BluetoothConnectionBloc>();

        final connectedDevices =
            state.devices.where((d) => d.isSystemConnected).toList();
        final scannedDevices =
            state.devices.where((d) => !d.isSystemConnected).toList();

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
                      onBackPressed: () => _onBack(context, state),
                      title: locale.health,
                      icon: Padding(
                        padding: const EdgeInsets.all(17),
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

                            // ── Bluetooth disabled ──────────────────────────
                            if (state.phase == ScanPhase.bluetoothOff) ...[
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
                                  onTap: () {
                                    if (Platform.isAndroid) {
                                      bloc.add(const TurnOnBluetooth());
                                    } else {
                                      _showEnableBluetoothDialog(context);
                                    }
                                  },
                                  child: Text(
                                    locale.enableBluetooth,
                                    style: textStyle.body.cDMBody16.copyWith(
                                      color: color.textColors.textBrand900,
                                      fontSize: 18.sp,
                                    ),
                                  ),
                                ),
                              ),

                            // ── Scanning / results ──────────────────────────
                            ] else ...[
                              Padding(
                                padding: EdgeInsets.only(bottom: 13.h),
                                child: Text(
                                  locale.lookingForDevices,
                                  style: textStyle.body.cDSBBody24,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(bottom: 28.h),
                                child: Text(
                                  locale.exploreNature,
                                  style: textStyle.body.sfRBody14.copyWith(
                                    color: color.textColors.textBlack
                                        .withValues(alpha: 0.6),
                                    height: 20 / 14,
                                  ),
                                ),
                              ),

                              // ── Connected devices ─────────────────────────
                              if (connectedDevices.isNotEmpty) ...[
                                _SectionLabel(
                                  text: 'Connected',
                                  color: color,
                                  textStyle: textStyle,
                                ),
                                SizedBox(height: 12.h),
                                _DeviceGrid(
                                  devices: connectedDevices,
                                  connectionStatuses: state.connectionStatuses,
                                  onConnect: (d) =>
                                      bloc.add(ConnectDevice(d.id)),
                                  onDisconnect: (d) =>
                                      bloc.add(DisconnectDevice(d.id)),
                                  color: color,
                                  textStyle: textStyle,
                                ),
                                SizedBox(height: 24.h),
                              ],

                              // ── Available devices ─────────────────────────
                              _SectionLabel(
                                text: locale.availableDevices,
                                color: color,
                                textStyle: textStyle,
                              ),
                              SizedBox(height: 12.h),

                              if (state.isScanning)
                                Center(
                                  child: Padding(
                                    padding:
                                        EdgeInsets.symmetric(vertical: 24.h),
                                    child: SizedBox(
                                      width: 36.w,
                                      height: 36.h,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 3,
                                        color: color.textColors.textBrand900,
                                      ),
                                    ),
                                  ),
                                ),

                              if (scannedDevices.isNotEmpty ||
                                  Platform.isIOS) ...[
                                _DeviceGrid(
                                  devices: [
                                    ...scannedDevices,
                                    if (Platform.isIOS)
                                      const ScannedDevice(
                                        id: '__apple_health__',
                                        displayName: 'Apple Health',
                                        knownType: BluetoothDeviceType.apple,
                                        isSystemConnected: true,
                                      ),
                                  ],
                                  connectionStatuses: state.connectionStatuses,
                                  onConnect: (d) =>
                                      bloc.add(ConnectDevice(d.id)),
                                  onDisconnect: (d) =>
                                      bloc.add(DisconnectDevice(d.id)),
                                  color: color,
                                  textStyle: textStyle,
                                ),
                              ],

                              if (!state.isScanning)
                                Padding(
                                  padding: EdgeInsets.only(top: 21.h),
                                  child: Center(
                                    child: GestureDetector(
                                      onTap: () => bloc.add(const StartScan()),
                                      child: Text(
                                        locale.scanAgain,
                                        style:
                                            textStyle.body.cDMBody16.copyWith(
                                          color: color.textColors.textBrand900,
                                          fontSize: 18.sp,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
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
      },
    );
  }
}

// ── Section label ────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({
    required this.text,
    required this.color,
    required this.textStyle,
  });

  final String text;
  final dynamic color;
  final dynamic textStyle;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: textStyle.body.sfRBody14.copyWith(
        color: color.textColors.textBlack.withValues(alpha: 0.6),
      ),
    );
  }
}

// ── Device grid ──────────────────────────────────────────────────────────────

class _DeviceGrid extends StatelessWidget {
  const _DeviceGrid({
    required this.devices,
    required this.connectionStatuses,
    required this.onConnect,
    required this.onDisconnect,
    required this.color,
    required this.textStyle,
  });

  final List<ScannedDevice> devices;
  final Map<String, BleConnectionStatus> connectionStatuses;
  final void Function(ScannedDevice) onConnect;
  final void Function(ScannedDevice) onDisconnect;
  final dynamic color;
  final dynamic textStyle;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      crossAxisSpacing: 6.w,
      mainAxisSpacing: 6.h,
      childAspectRatio: 170 / 159,
      physics: const NeverScrollableScrollPhysics(),
      children: devices
          .map(
            (device) => _DeviceCard(
              device: device,
              status: connectionStatuses[device.id] ??
                  (device.isSystemConnected
                      ? BleConnectionStatus.connected
                      : BleConnectionStatus.disconnected),
              onConnect: () => onConnect(device),
              onDisconnect: () => onDisconnect(device),
              color: color,
              textStyle: textStyle,
            ),
          )
          .toList(),
    );
  }
}

// ── Device card ──────────────────────────────────────────────────────────────

class _DeviceCard extends StatelessWidget {
  const _DeviceCard({
    required this.device,
    required this.status,
    required this.onConnect,
    required this.onDisconnect,
    required this.color,
    required this.textStyle,
  });

  final ScannedDevice device;
  final BleConnectionStatus status;
  final VoidCallback onConnect;
  final VoidCallback onDisconnect;
  final dynamic color;
  final dynamic textStyle;

  @override
  Widget build(BuildContext context) {
    // Apple Health static card — no BLE connect needed
    if (device.id == '__apple_health__') {
      return _buildCard(
        label: 'Connected',
        onTap: null,
        borderColor: color.textColors.textBrand900,
        labelColor: color.textColors.textBrand900,
      );
    }

    return switch (status) {
      BleConnectionStatus.connected => _buildCard(
          label: 'Disconnect',
          onTap: onDisconnect,
          borderColor: Colors.red,
          labelColor: Colors.red,
        ),
      BleConnectionStatus.connecting => _buildCard(
          label: 'Connecting...',
          onTap: null,
          borderColor: color.textColors.textBrand900,
          labelColor: color.textColors.textBrand900,
          showSpinner: true,
        ),
      BleConnectionStatus.disconnecting => _buildCard(
          label: 'Disconnecting...',
          onTap: null,
          borderColor: color.daisyWareframeColors.lightGrey,
          labelColor: color.daisyWareframeColors.lightGrey,
          showSpinner: true,
        ),
      BleConnectionStatus.error => _buildCard(
          label: 'Retry',
          onTap: onConnect,
          borderColor: Colors.red,
          labelColor: Colors.red,
        ),
      BleConnectionStatus.disconnected => _buildCard(
          label: 'Connect',
          onTap: onConnect,
          borderColor: color.textColors.textBrand900,
          labelColor: color.textColors.textBrand900,
        ),
    };
  }

  Widget _buildCard({
    required String? label,
    required VoidCallback? onTap,
    required Color borderColor,
    required Color labelColor,
    bool showSpinner = false,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: color.bgColors.bgWhite,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: color.daisyWareframeColors.lightGrey),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Center(
              child: Text(
                device.displayName,
                style: textStyle.body.cDMBody16,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          if (label != null)
            GestureDetector(
              onTap: onTap,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 6.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(color: borderColor),
                ),
                child: showSpinner
                    ? SizedBox(
                        height: 16.h,
                        child: Center(
                          child: SizedBox(
                            width: 14.w,
                            height: 14.h,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: labelColor,
                            ),
                          ),
                        ),
                      )
                    : Text(
                        label,
                        textAlign: TextAlign.center,
                        style: textStyle.body.cDMBody14
                            .copyWith(color: labelColor),
                      ),
              ),
            ),
        ],
      ),
    );
  }
}
