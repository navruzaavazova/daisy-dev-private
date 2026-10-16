import 'dart:async';

import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'edit_profile_event.dart';
part 'edit_profile_state.dart';
part 'edit_profile_bloc.freezed.dart';

class EditProfileBloc extends BaseBloc<EditProfileEvent, EditProfileState> {
  EditProfileBloc({
    required EditProfileUseCase editProfileUseCase,
  })  : _editProfileUseCase = editProfileUseCase,
        super(EditProfileState()) {
    on<SetEditProfileEvent>(_setEditProfile);
  }

  final EditProfileUseCase _editProfileUseCase;

  Future<void> _setEditProfile(
      SetEditProfileEvent event, Emitter<EditProfileState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _editProfileUseCase(ProfileModelUseCaseParams(
      user: event.profile.user,
      firstName: event.profile.firstName,
      lastName: event.profile.lastName,
      email: event.profile.email,
      dateOfBirth: event.profile.dateOfBirth,
      profilePicture: event.profile.profilePicture,
      removeProfilePicture: event.profile.removeProfilePicture,
      isAppleCalendarEnabled: event.profile.isAppleCalendarEnabled,
      isGoogleCalendarEnabled: event.profile.isGoogleCalendarEnabled,
      timezone: event.profile.timezone,
    ));
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          profile: s,
          status: Statuses.success,
        ),
      ),
    );
  }
}
