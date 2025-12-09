import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';

part 'apple_health_event.dart';
part 'apple_health_state.dart';
part 'apple_health_bloc.freezed.dart';

class AppleHealthBloc extends BaseBloc<AppleHealthEvent, AppleHealthState> {
  final ImportAppleHealthService _importService;
  final HealthPermissionStorage _permissionStorage;

  AppleHealthBloc({
    required ImportAppleHealthService importService,
    required HealthPermissionStorage permissionStorage,
  })  : _importService = importService,
        _permissionStorage = permissionStorage,
        super(const AppleHealthState()) {
    on<CheckPermission>(_onCheckPermission);
    on<RequestPermission>(_onRequestPermission);
    on<Import>(_onImport);
    on<InitializeAppleHealth>(_onInitialize);
  }

  Future<void> _onCheckPermission(
      CheckPermission event, Emitter<AppleHealthState> emit) async {
    emit(state.copyWith(status: Statuses.loading));

    final saved = _permissionStorage.getSyncEnabled();

    emit(
      state.copyWith(
        status: Statuses.success,
        permissionGranted: saved,
      ),
    );
  }

  Future<void> _onRequestPermission(
      RequestPermission event, Emitter<AppleHealthState> emit) async {
    emit(state.copyWith(status: Statuses.loading));

    final authorized = await _importService.requestPermission();
    await _permissionStorage.saveSyncEnabled(authorized);

    emit(
      state.copyWith(
        status: Statuses.success,
        permissionGranted: authorized,
      ),
    );
  }

  Future<void> _onImport(Import event, Emitter<AppleHealthState> emit) async {
    emit(state.copyWith(status: Statuses.loading));

    try {
      await _importService.import();
      emit(state.copyWith(status: Statuses.success));
    } catch (e) {
      emit(
        state.copyWith(
          status: Statuses.error,
        ),
      );
    }
  }

  Future<void> _onInitialize(
    InitializeAppleHealth event,
    Emitter<AppleHealthState> emit,
  ) async {
    emit(state.copyWith(status: Statuses.loading));

    final saved = _permissionStorage.getSyncEnabled();

    if (saved == false) {
      // Первый запуск: спрашиваем разрешение
      final authorized = await _importService.requestPermission();
      await _permissionStorage.saveSyncEnabled(authorized);

      emit(state.copyWith(
        permissionGranted: authorized,
        status: Statuses.success,
      ));

      if (authorized) {
        await _performImport(emit);
      }
    } else {
      emit(state.copyWith(
        permissionGranted: saved,
        status: Statuses.success,
      ));

      if (saved) {
        await _performImport(emit);
      }
    }
  }

  Future<void> _performImport(Emitter<AppleHealthState> emit) async {
    try {
      await _importService.import();
      emit(state.copyWith(status: Statuses.success));
    } catch (_) {
      emit(state.copyWith(status: Statuses.error));
    }
  }
}
