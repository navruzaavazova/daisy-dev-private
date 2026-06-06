import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class DeviceSyncButton extends StatelessWidget {
  const DeviceSyncButton({
    super.key,
    required this.isGarminSynced,
    required this.isWhoopSynced,
    required this.isGarminLinked,
    required this.isWhoopLinked,
    this.garminModule = const GarminDiModule(),
    this.whoopModule = const WhoopDiModule(),
  });

  final bool isGarminSynced;
  final bool isWhoopSynced;
  final bool isGarminLinked;
  final bool isWhoopLinked;
  final GarminDiModule garminModule;
  final WhoopDiModule whoopModule;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: garminModule,
      child: BlocDisposer<GarminSyncBloc>(
        create: (_) => garminModule.get<GarminSyncBloc>(),
        builder: (_, garminBloc) => BlocProvider<GarminSyncBloc>(
          create: (_) => garminBloc,
          child: DiScopeWidget(
            module: whoopModule,
            child: BlocDisposer<WhoopSyncBloc>(
              create: (_) => whoopModule.get<WhoopSyncBloc>(),
              builder: (_, whoopBloc) => BlocProvider<WhoopSyncBloc>(
                create: (_) => whoopBloc,
                child: _DeviceSyncButtonBody(
                  isGarminSynced: isGarminSynced,
                  isWhoopSynced: isWhoopSynced,
                  isGarminLinked: isGarminLinked,
                  isWhoopLinked: isWhoopLinked,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DeviceSyncButtonBody extends StatelessWidget {
  const _DeviceSyncButtonBody({
    required this.isGarminSynced,
    required this.isWhoopSynced,
    required this.isGarminLinked,
    required this.isWhoopLinked,
  });

  final bool isGarminSynced;
  final bool isWhoopSynced;
  final bool isGarminLinked;
  final bool isWhoopLinked;

  Future<void> _refreshProviders() async {
    final useCase = GetIt.instance<GetHealthProvidersUseCase>();
    final result = await useCase(NoParams());
    result.fold(
      onFailure: (_) {},
      onSuccess: (providers) {
        final storage = GetIt.instance<HealthSyncSourceStorage>();
        HealthProviderModel? find(String name) {
          try {
            return providers.firstWhere((e) => e.provider == name);
          } catch (_) {
            return null;
          }
        }
        final garmin = find('garmin');
        final whoop = find('whoop');
        storage.saveGarminSynced(garmin?.isSynced ?? false);
        storage.saveWhoopSynced(whoop?.isSynced ?? false);
        if (garmin?.id != null) storage.saveGarminId(garmin!.id);
        if (whoop?.id != null) storage.saveWhoopId(whoop!.id);
        storage.saveGarminMain(garmin?.isMain ?? false);
        storage.saveWhoopMain(whoop?.isMain ?? false);
      },
    );
  }

  void _showError(BuildContext context, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("An unknown error occurred with server"),
        backgroundColor: color,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return MultiBlocListener(
      listeners: [
        BlocListener<GarminSyncBloc, GarminSyncState>(
          listenWhen: (prev, curr) =>
              prev.status != curr.status || prev.error != curr.error,
          listener: (context, state) {
            if (state.status.isSuccess) {
              _refreshProviders();
            } else if (state.status.isError) {
              _showError(context, color.button.bgPrimary);
            }
          },
        ),
        BlocListener<WhoopSyncBloc, WhoopSyncState>(
          listenWhen: (prev, curr) =>
              prev.status != curr.status || prev.error != curr.error,
          listener: (context, state) {
            if (state.status.isSuccess) {
              _refreshProviders();
            } else if (state.status.isError) {
              _showError(context, color.button.bgPrimary);
            }
          },
        ),
      ],
      child: BlocBuilder<GarminSyncBloc, GarminSyncState>(
        builder: (context, garminState) {
          return BlocBuilder<WhoopSyncBloc, WhoopSyncState>(
            builder: (context, whoopState) {
              final isLoading = garminState.status.isLoading ||
                  whoopState.status.isLoading;

              final isSyncOn = !isGarminSynced && !isWhoopSynced;

              return CustomButton(
                onPressed: () {
                  if (isSyncOn) {
                    if (isGarminLinked) {
                      context
                          .read<GarminSyncBloc>()
                          .add(const SyncGarminSyncEvent());
                    }
                    if (isWhoopLinked) {
                      context
                          .read<WhoopSyncBloc>()
                          .add(const SyncWhoopSyncEvent());
                    }
                  } else {
                    if (isGarminSynced) {
                      context
                          .read<GarminSyncBloc>()
                          .add(UnsyncGarminSyncEvent());
                    }
                    if (isWhoopSynced) {
                      context
                          .read<WhoopSyncBloc>()
                          .add(UnsyncWhoopSyncEvent());
                    }
                  }
                },
                isLoading: isLoading,
                borderRadius: 100.r,
                buttonColor: color.button.bgDark200,
                height: 38.h,
                width: 100.w,
                child: Center(
                  child: Text(
                    isSyncOn ? 'Sync On' : 'Sync Off',
                    style: textStyle.body.sfSBBody16.copyWith(
                      color: color.textColors.textWhite,
                      fontSize: 14,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
