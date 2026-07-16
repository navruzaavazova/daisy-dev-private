part of 'revenue_cat_bloc.dart';

@freezed
abstract class RevenueCatState with _$RevenueCatState {
  const factory RevenueCatState({
    @Default(Statuses.initial) Statuses status,
    @Default(false) bool isPro,
    Failure? error,
  }) = _RevenueCatState;
  const RevenueCatState._();
}
