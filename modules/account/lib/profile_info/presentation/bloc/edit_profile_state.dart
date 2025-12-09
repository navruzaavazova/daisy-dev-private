part of 'edit_profile_bloc.dart';

@freezed
abstract class EditProfileState with _$EditProfileState {
  const factory EditProfileState({
    @Default(Statuses.initial) Statuses status,
    ProfileModel? profile,
    Failure? error,
  }) = _EditProfileState;
  const EditProfileState._();
}
