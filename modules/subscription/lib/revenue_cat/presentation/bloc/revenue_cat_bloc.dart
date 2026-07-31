import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';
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

    // Идентификация ведётся от сигнала сессии: account пушит user id после
    // загрузки профиля, null — при логауте. Блок ни от каких экранов и других
    // блоков не зависит. Подписки отменяются в BaseBloc.close().
    subs.add(
      userSessionSignal.stream.listen(
        (userId) => add(_UserSessionChanged(userId: userId)),
      ),
    );

    // Pro-статус живой: покупка/продление/отмена приходят стримом от SDK.
    subs.add(
      _service.customerInfoUpdates.listen(
        (info) => add(
          _ProStatusChanged(
            isPro: info.entitlements.active.containsKey(kProEntitlementId),
          ),
        ),
      ),
    );

    // Если профиль успел загрузиться до создания блока — не ждём следующего
    // события стрима.
    if (userSessionSignal.currentUserId != null) {
      add(_UserSessionChanged(userId: userSessionSignal.currentUserId));
    }
  }

  final RevenueCatService _service;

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
      emit(state.copyWith(status: Statuses.initial, isPro: false));
      return;
    }

    emit(state.copyWith(status: Statuses.loading));

    if (_service.isConfigured) {
      await _service.logIn(userId.toString());
    } else {
      await _service.configure(appUserId: userId.toString());
    }

    final isPro = await _service.isProActive();
    emit(state.copyWith(status: Statuses.success, isPro: isPro));
  }

  void _onProStatusChanged(
    _ProStatusChanged event,
    Emitter<RevenueCatState> emit,
  ) {
    emit(state.copyWith(isPro: event.isPro));
  }
}
