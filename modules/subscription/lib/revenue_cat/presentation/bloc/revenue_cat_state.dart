part of 'revenue_cat_bloc.dart';

@freezed
abstract class RevenueCatState with _$RevenueCatState {
  const factory RevenueCatState({
    @Default(Statuses.initial) Statuses status,
    @Default(ProStatus.free) ProStatus plan,
    Failure? error,
  }) = _RevenueCatState;
  const RevenueCatState._();

  bool get isPro => plan.isPro;
}
