part of 'get_profile_info_bloc.dart';

@freezed
abstract class GetProfileInfoState with _$GetProfileInfoState {
  const factory GetProfileInfoState({
    @Default(Statuses.initial) Statuses status,
    ProfileModel? profile,
    Failure? error,
  }) = _GetProfileInfoState;
  const GetProfileInfoState._();
}
