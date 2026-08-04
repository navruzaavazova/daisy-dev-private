import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';
import 'package:subscription/revenue_cat/domain/models/models.dart';
import 'package:subscription/revenue_cat/service/revenue_cat_service.dart';

part 'revenue_cat_event.dart';
part 'revenue_cat_state.dart';
part 'revenue_cat_bloc.freezed.dart';

class RevenueCatBloc extends BaseBloc<RevenueCatEvent, RevenueCatState> {
  RevenueCatBloc({
    required RevenueCatService service,
    required UserSessionSignal userSessionSignal,
  })  : _service = service,
        super(const RevenueCatState()) {
    on<_UserSessionChanged>(_onUserSessionChanged);
    on<_ProStatusChanged>(_onProStatusChanged);
    on<RevenueCatRefreshRequested>(_onRefreshRequested);

    // Идентификация ведётся от сигнала сессии: account пушит user id после
    // загрузки профиля, null — при логауте. Блок ни от каких экранов и других
    // блоков не зависит. Подписки отменяются в BaseBloc.close().
    subs.add(
      userSessionSignal.stream.listen(
        (userId) => add(_UserSessionChanged(userId: userId)),
      ),
    );

    // Pro-статус живой: покупка/продление/отмена приходят стримом от SDK.
    // Пуш свежее любого нашего await-а, поэтому помечаем момент его прихода.
    subs.add(
      _service.proStatusUpdates.listen((plan) {
        _lastSdkPushAt = DateTime.now();
        add(_ProStatusChanged(plan: plan));
      }),
    );

    // Если профиль успел загрузиться до создания блока — не ждём следующего
    // события стрима.
    if (userSessionSignal.currentUserId != null) {
      add(_UserSessionChanged(userId: userSessionSignal.currentUserId));
    }
  }

  final RevenueCatService _service;

  /// Когда SDK последний раз присылал статус сам. Обработчики здесь идут на
  /// дефолтном (конкурентном) трансформере, поэтому долгий await может
  /// вернуться уже с устаревшими данными и затереть свежий пуш — ровно то,
  /// из-за чего экран продолжает показывать Free после покупки.
  DateTime? _lastSdkPushAt;

  bool _isStale(DateTime startedAt) => _lastSdkPushAt?.isAfter(startedAt) ?? false;

  /// id пришёл — привязываем подписчика RevenueCat к пользователю бэкенда,
  /// null (логаут) — отвязываем. configure()/logIn() без ключа — no-op,
  /// поэтому без secrets.json приложение работает как раньше.
  Future<void> _onUserSessionChanged(
    _UserSessionChanged event,
    Emitter<RevenueCatState> emit,
  ) async {
    final userId = event.userId;

    if (userId == null) {
      await _service.logOut();
      emit(state.copyWith(status: Statuses.initial, plan: ProStatus.free));
      return;
    }

    emit(state.copyWith(status: Statuses.loading));
    final startedAt = DateTime.now();

    if (_service.isConfigured) {
      await _service.logIn(userId.toString());
    } else {
      await _service.configure(appUserId: userId.toString());
    }

    final plan = await _service.currentProStatus();
    if (_isStale(startedAt)) {
      emit(state.copyWith(status: Statuses.success));
      return;
    }
    emit(state.copyWith(status: Statuses.success, plan: plan));
  }

  void _onProStatusChanged(
    _ProStatusChanged event,
    Emitter<RevenueCatState> emit,
  ) {
    emit(state.copyWith(plan: event.plan));
  }

  /// Без `Statuses.loading`: бейдж рисуется от [RevenueCatState.plan], лишний
  /// промежуточный ребилд ему только мешает.
  Future<void> _onRefreshRequested(
    RevenueCatRefreshRequested event,
    Emitter<RevenueCatState> emit,
  ) async {
    if (!_service.isConfigured) return;

    final startedAt = DateTime.now();
    final plan = await _service.refreshProStatus();
    if (_isStale(startedAt)) return;

    emit(state.copyWith(status: Statuses.success, plan: plan));
  }
}
