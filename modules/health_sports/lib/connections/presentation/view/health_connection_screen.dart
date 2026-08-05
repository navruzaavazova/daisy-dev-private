import 'dart:io';

import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class HealthConnection extends StatefulWidget {
  const HealthConnection({
    required this.router,
    super.key,
  });

  final HealthConnectionRouter router;

  @override
  State<HealthConnection> createState() => _HealthConnectionState();
}

class _HealthConnectionState extends State<HealthConnection> {
  bool _nativeHealthLinked = false;

  final _garminModule = const GarminDiModule();
  final _whoopModule = const WhoopDiModule();
  final _googleFitService = GoogleFitService();

  @override
  void initState() {
    super.initState();
    context.read<GetHealthProvidersBloc>().add(const SetGetHealthProvidersEvent());
    _refreshNativePermission();
  }

  Future<void> _refreshNativePermission() async {
    final bool result;
    if (Platform.isIOS) {
      // iOS: HealthKit.hasPermissions() always returns null due to Apple's
      // privacy restrictions — the real auth status can't be detected. The only
      // signal we have is the flag set during the in-app authorization flow.
      result = GetIt.instance<HealthPermissionStorage>().getSyncEnabled();
    } else {
      // Android (Health Connect): проверяем реальный грант по ключевому типу
      // (steps), а не по всему списку типов — иначе один невыданный
      // необязательный тип ломает детект. Флаг — как запасной сигнал.
      final hasCore = await _googleFitService.hasCorePermissions();
      final stored = GetIt.instance<GoogleFitPermissionStorage>().getSyncEnabled();
      result = hasCore || stored;
    }
    if (mounted) setState(() => _nativeHealthLinked = result);
  }

  void _showSyncError(BuildContext context) {
    final color = context.themes.colors;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('An unknown error occurred with server'),
        backgroundColor: color.button.bgPrimary,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showDisconnected(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Device disconnected'),
        duration: Duration(seconds: 3),
      ),
    );
  }

  void _trySetMain(BuildContext context, HealthProviderModel provider) {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Set as primary device?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<GetHealthProvidersBloc>().add(PatchHealthProviderEvent(
                    id: provider.id,
                    isMain: true,
                    provider: provider.provider,
                  ));
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  void _tryDisconnect(
    BuildContext context, {
    required String deviceName,
    required VoidCallback onConfirm,
  }) {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: Center(
          child: Text(
            'Disconnect $deviceName?',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(
                color: Colors.black,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              onConfirm();
            },
            child: const Text(
              'Confirm',
              style: TextStyle(
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Health Connect может отсутствовать (Android < 14 без установленного
  /// приложения, часть прошивок) или быть устаревшим. В обоих случаях плагин
  /// бросает UnsupportedError, поэтому до входа во флоу ведём юзера в Play.
  Future<bool> _ensureHealthConnectReady() async {
    if (!Platform.isAndroid) return true;

    final availability = await _googleFitService.checkAvailability();
    if (availability == HealthConnectAvailability.available) return true;
    if (!mounted) return false;

    final locale = context.healthLocale;
    final isUpdate = availability == HealthConnectAvailability.updateRequired;

    final proceed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          isUpdate ? locale.healthConnectUpdateRequired : locale.healthConnectRequired,
          textAlign: TextAlign.center,
        ),
        content: Text(
          isUpdate ? locale.healthConnectOutdated : locale.healthConnectNotInstalled,
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(
              locale.cancel,
              style: const TextStyle(color: Colors.black),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(
              isUpdate ? locale.update : locale.install,
              style: const TextStyle(color: Colors.black),
            ),
          ),
        ],
      ),
    );

    if (proceed == true) await _googleFitService.installHealthConnect();
    return false;
  }

  Future<void> _onAddNativeHealth() async {
    if (!await _ensureHealthConnectReady()) return;
    if (!mounted) return;

    await widget.router.navigateToHealthDashboard(context);
    if (mounted) _refreshNativePermission();
  }

  Future<void> _onConnectDevice(
    BuildContext context, {
    required bool isGarmin,
  }) async {
    final connected = await widget.router.navigateToDeviceConnection(
      context: context,
      isGarmin: isGarmin,
    );
    if (!context.mounted || connected != true) return;

    // Single providers refresh after a successful webview connection.
    context.read<GetHealthProvidersBloc>().add(const SetGetHealthProvidersEvent());

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      isScrollControlled: true,
      builder: (sheetContext) => AccountAdded(
        isSuccess: true,
        title: context.healthLocale.connectionPending,
        goDashboard: () => Navigator.of(sheetContext).pop(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final image = Assets.images;
    final icon = Assets.icons;
    final locale = context.healthLocale;
    final textStyle = context.themes.textStyles;
    return MultiBlocListener(
      listeners: [
        BlocListener<GetHealthProvidersBloc, GetHealthProvidersState>(
          listenWhen: (prev, curr) => prev.providers != curr.providers,
          listener: (context, state) {
            final providers = state.providers;
            if (providers == null) return;

            HealthProviderModel? find(String name) {
              try {
                return providers.firstWhere((e) => e.provider == name);
              } catch (_) {
                return null;
              }
            }

            final garmin = find('garmin');
            final whoop = find('whoop');

            final storage = GetIt.instance<HealthSyncSourceStorage>();
            storage.saveGarminSynced(garmin?.isSynced ?? false);
            storage.saveWhoopSynced(whoop?.isSynced ?? false);

            final synced = providers
                .where((e) => e.isSynced && (e.provider == 'garmin' || e.provider == 'whoop'))
                .toList();
            if (synced.length == 1 && !synced.first.isMain) {
              context.read<GetHealthProvidersBloc>().add(PatchHealthProviderEvent(
                    id: synced.first.id,
                    isMain: true,
                    provider: synced.first.provider,
                  ));
            }
          },
        ),
        BlocListener<GetHealthProvidersBloc, GetHealthProvidersState>(
          listenWhen: (prev, curr) =>
              prev.patchStatus != curr.patchStatus && curr.patchStatus == Statuses.success,
          listener: (context, state) {
            final storage = GetIt.instance<HealthSyncSourceStorage>();
            if (state.patchedProvider == 'garmin') {
              storage.saveGarminMain(true);
              storage.saveWhoopMain(false);
            } else if (state.patchedProvider == 'whoop') {
              storage.saveWhoopMain(true);
              storage.saveGarminMain(false);
            }
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Device set as primary'),
                duration: Duration(seconds: 3),
              ),
            );
          },
        ),
      ],
      child: Scaffold(
        backgroundColor: color.bgColors.bgWhite,
        body: Stack(
          children: [
            Positioned(
              bottom: 15,
              top: -5,
              right: -5,
              left: 0,
              child: image.bgLeftEllipse.image(
                fit: BoxFit.cover,
              ),
            ),
            SafeArea(
              child: Column(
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
                  SizedBox(height: 19.h),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(horizontal: 24.h),
                      child: Column(
                        spacing: 19.h,
                        children: [
                          Column(
                            children: [
                              Text(
                                locale.welcomeToHealth,
                                style: textStyle.body.cDSBBody24,
                                textAlign: TextAlign.center,
                              ),
                              Text(
                                locale.daisyHealthHelp,
                                style: textStyle.body.sfRBody14.copyWith(
                                  color: color.textColors.textBlack.withValues(alpha: 0.6),
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              top: 8.h,
                              bottom: 8.h,
                            ),
                            child: CommonContainer(
                              hasShadow: true,
                              borderRadius: 20,
                              borderColor: color.colorTransparent.transparent,
                              bgColor: color.bgColors.bgWhite,
                              child: BlocBuilder<GetHealthProvidersBloc, GetHealthProvidersState>(
                                builder: (context, state) {
                                  final isGarminSynced = state.providers
                                          ?.any((e) => e.provider == 'garmin' && e.isSynced) ??
                                      false;
                                  final isWhoopSynced = state.providers
                                          ?.any((e) => e.provider == 'whoop' && e.isSynced) ??
                                      false;
                                  final hasAnyDevice =
                                      _nativeHealthLinked || isGarminSynced || isWhoopSynced;

                                  HealthProviderModel? findMain(String name) {
                                    try {
                                      return state.providers?.firstWhere(
                                        (e) => e.provider == name && e.isSynced && e.isMain,
                                      );
                                    } catch (_) {
                                      return null;
                                    }
                                  }

                                  final mainDevice = findMain('garmin') ?? findMain('whoop');

                                  Widget imageSection;
                                  if (mainDevice != null) {
                                    final deviceImage = mainDevice.provider == 'garmin'
                                        ? image.garmin.image(fit: BoxFit.contain)
                                        : image.whoopImage.image(fit: BoxFit.contain);
                                    imageSection = Padding(
                                      padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 36),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          deviceImage,
                                          Text(
                                            mainDevice.provider == 'garmin' ? 'Garmin' : 'Whoop',
                                            style: textStyle.body.cDMBody24,
                                          ),
                                          Text(
                                            'Primary device for data and statistics',
                                            style: textStyle.body.sfMBody14.copyWith(
                                              color: color.textColors.textGray600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  } else {
                                    imageSection = Column(
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.symmetric(vertical: 20.h),
                                          child: image.connectionWatch.image(
                                            width: 90.w,
                                            height: 90.h,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 70,
                                          width: 220.w,
                                          child: Text(
                                            locale.noDevicesFound,
                                            style: textStyle.body.sfRBody14.copyWith(
                                              color:
                                                  color.textColors.textBlack.withValues(alpha: 0.6),
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ],
                                    );
                                  }

                                  return Column(
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 6.w,
                                          vertical: 4.h,
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              hasAnyDevice
                                                  ? locale.goToDashboard
                                                  : locale.connectFitnessPal,
                                              style: textStyle.body.cDMBody16.copyWith(
                                                color: color.textColors.textBrand900,
                                              ),
                                            ),
                                            if (hasAnyDevice)
                                              GestureDetector(
                                                onTap: () => widget.router
                                                    .navigateToHealthDashboard(context),
                                                child: CommonContainer(
                                                  borderRadius: 26.5,
                                                  width: 40.w,
                                                  height: 40.h,
                                                  borderColor: color.colorTransparent.transparent,
                                                  bgColor: color.button.bgSub,
                                                  child: Padding(
                                                    padding: const EdgeInsets.all(11.0),
                                                    child: icon.chevronRight.svg(
                                                      width: 18.w,
                                                      height: 18.h,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                      SingleLine(
                                        width: double.infinity,
                                        height: 1,
                                        color: color.daisyWareframeColors.lightGrey,
                                      ),
                                      imageSection,
                                    ],
                                  );
                                },
                              ),
                            ),
                          ),
                          DiScopeWidget(
                            module: _garminModule,
                            child: BlocDisposer<GarminSyncBloc>(
                              create: (_) => _garminModule.get<GarminSyncBloc>(),
                              builder: (_, garminBloc) => BlocProvider<GarminSyncBloc>(
                                create: (_) => garminBloc,
                                child: DiScopeWidget(
                                  module: _whoopModule,
                                  child: BlocDisposer<WhoopSyncBloc>(
                                    create: (_) => _whoopModule.get<WhoopSyncBloc>(),
                                    builder: (_, whoopBloc) => BlocProvider<WhoopSyncBloc>(
                                      create: (_) => whoopBloc,
                                      child: MultiBlocListener(
                                        listeners: [
                                          BlocListener<GarminSyncBloc, GarminSyncState>(
                                            listenWhen: (prev, curr) =>
                                                prev.status != curr.status ||
                                                prev.error != curr.error,
                                            listener: (context, state) {
                                              if (state.status.isSuccess) {
                                                context
                                                    .read<GetHealthProvidersBloc>()
                                                    .add(const SetGetHealthProvidersEvent());
                                              } else if (state.status.isError) {
                                                _showSyncError(context);
                                              }
                                            },
                                          ),
                                          BlocListener<WhoopSyncBloc, WhoopSyncState>(
                                            listenWhen: (prev, curr) =>
                                                prev.status != curr.status ||
                                                prev.error != curr.error,
                                            listener: (context, state) {
                                              if (state.status.isSuccess) {
                                                context
                                                    .read<GetHealthProvidersBloc>()
                                                    .add(const SetGetHealthProvidersEvent());
                                              } else if (state.status.isError) {
                                                _showSyncError(context);
                                              }
                                            },
                                          ),
                                          BlocListener<GarminSyncBloc, GarminSyncState>(
                                            listenWhen: (prev, curr) =>
                                                prev.disconnectStatus != curr.disconnectStatus,
                                            listener: (context, state) {
                                              if (state.disconnectStatus.isSuccess) {
                                                context
                                                    .read<GetHealthProvidersBloc>()
                                                    .add(const SetGetHealthProvidersEvent());
                                                _showDisconnected(context);
                                              } else if (state.disconnectStatus.isError) {
                                                _showSyncError(context);
                                              }
                                            },
                                          ),
                                          BlocListener<WhoopSyncBloc, WhoopSyncState>(
                                            listenWhen: (prev, curr) =>
                                                prev.disconnectStatus != curr.disconnectStatus,
                                            listener: (context, state) {
                                              if (state.disconnectStatus.isSuccess) {
                                                context
                                                    .read<GetHealthProvidersBloc>()
                                                    .add(const SetGetHealthProvidersEvent());
                                                _showDisconnected(context);
                                              } else if (state.disconnectStatus.isError) {
                                                _showSyncError(context);
                                              }
                                            },
                                          ),
                                        ],
                                        child: Column(
                                          spacing: 10.h,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              spacing: 10.w,
                                              children: [
                                                Text(
                                                  locale.linkServices,
                                                  style: textStyle.body.cDMBody16.copyWith(
                                                    color: color.textColors.textBrand900,
                                                  ),
                                                ),
                                                Expanded(
                                                  child: SingleLine(
                                                    width: double.infinity,
                                                    height: 1,
                                                    color: color.daisyWareframeColors.lightGrey,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            BlocBuilder<GetHealthProvidersBloc,
                                                GetHealthProvidersState>(
                                              builder: (context, state) {
                                                HealthProviderModel? findProvider(String name) {
                                                  try {
                                                    return state.providers?.firstWhere(
                                                      (e) => e.provider == name,
                                                    );
                                                  } catch (_) {
                                                    return null;
                                                  }
                                                }

                                                final garmin = findProvider('garmin');
                                                final whoop = findProvider('whoop');

                                                return Column(
                                                  spacing: 10.h,
                                                  children: [
                                                    ServiceCard(
                                                      onDelete: () {
                                                        if (whoop == null) return;
                                                        _tryDisconnect(
                                                          context,
                                                          deviceName: locale.whoopFitness,
                                                          onConfirm: () =>
                                                              context.read<WhoopSyncBloc>().add(
                                                                    const DisconnectWhoopSyncEvent(),
                                                                  ),
                                                        );
                                                      },
                                                      onAddAccount: whoop != null
                                                          ? null
                                                          : () => _onConnectDevice(
                                                                context,
                                                                isGarmin: false,
                                                              ),
                                                      onSyncToggle: whoop != null
                                                          ? () {
                                                              if (whoop.isSynced) {
                                                                context
                                                                    .read<WhoopSyncBloc>()
                                                                    .add(UnsyncWhoopSyncEvent());
                                                              } else {
                                                                context.read<WhoopSyncBloc>().add(
                                                                    const SyncWhoopSyncEvent());
                                                              }
                                                            }
                                                          : null,
                                                      onTap: (whoop != null && !(whoop.isMain))
                                                          ? () => _trySetMain(context, whoop)
                                                          : null,
                                                      isSynced: whoop?.isSynced ?? false,
                                                      isMain: whoop?.isMain ?? false,
                                                      watchName: locale.whoopFitness,
                                                      watchModel: locale.linkServices,
                                                    ),
                                                    ServiceCard(
                                                      onDelete: () {
                                                        if (garmin == null) return;
                                                        _tryDisconnect(
                                                          context,
                                                          deviceName: locale.garminHealth,
                                                          onConfirm: () =>
                                                              context.read<GarminSyncBloc>().add(
                                                                    const DisconnectGarminSyncEvent(),
                                                                  ),
                                                        );
                                                      },
                                                      onAddAccount: garmin != null
                                                          ? null
                                                          : () => _onConnectDevice(
                                                                context,
                                                                isGarmin: true,
                                                              ),
                                                      onSyncToggle: garmin != null
                                                          ? () {
                                                              if (garmin.isSynced) {
                                                                context
                                                                    .read<GarminSyncBloc>()
                                                                    .add(UnsyncGarminSyncEvent());
                                                              } else {
                                                                context.read<GarminSyncBloc>().add(
                                                                    const SyncGarminSyncEvent());
                                                              }
                                                            }
                                                          : null,
                                                      onTap: (garmin != null && !(garmin.isMain))
                                                          ? () => _trySetMain(context, garmin)
                                                          : null,
                                                      isSynced: garmin?.isSynced ?? false,
                                                      isMain: garmin?.isMain ?? false,
                                                      watchName: locale.garminHealth,
                                                      watchModel: locale.linkServices,
                                                    ),
                                                  ],
                                                );
                                              },
                                            ),
                                            ServiceCard(
                                              onDelete: () {},
                                              onAddAccount:
                                                  _nativeHealthLinked ? null : _onAddNativeHealth,
                                              watchName: Platform.isIOS
                                                  ? locale.appleHealth
                                                  : locale.googleFit,
                                              watchModel: locale.linkServices,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
