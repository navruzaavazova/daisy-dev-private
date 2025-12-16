import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_sports/health_sports.dart';
import 'package:network/network.dart';


part 'google_fit_event.dart';
part 'google_fit_state.dart';
part 'google_fit_bloc.freezed.dart';

class GoogleFitBloc extends BaseBloc<GoogleFitEvent, GoogleFitState> {
  final ImportGoogleFitService _importService;
  final GoogleFitPermissionStorage _permissionStorage;

  GoogleFitBloc({
    required ImportGoogleFitService importService,
    required GoogleFitPermissionStorage permissionStorage,
  })  : _importService = importService,
        _permissionStorage = permissionStorage,
        super(const GoogleFitState()) {
    on<GoogleFitCheckPermission>(_onCheckPermission);
    on<GoogleFitRequestPermission>(_onRequestPermission);
    on<GoogleFitImport>(_onImport);
    on<InitializeGoogleFit>(_onInitialize);
  }

  Future<void> _onCheckPermission(
      GoogleFitCheckPermission event, Emitter<GoogleFitState> emit) async {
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
      GoogleFitRequestPermission event, Emitter<GoogleFitState> emit) async {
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

  Future<void> _onImport(
      GoogleFitImport event, Emitter<GoogleFitState> emit) async {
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
    InitializeGoogleFit event,
    Emitter<GoogleFitState> emit,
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

  Future<void> _performImport(Emitter<GoogleFitState> emit) async {
    try {
      await _importService.import();
      emit(state.copyWith(status: Statuses.success));
    } catch (_) {
      emit(state.copyWith(status: Statuses.error));
    }
  }
}
