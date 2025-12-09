part of 'edit_profile_bloc.dart';

@immutable
abstract class EditProfileEvent {
  const EditProfileEvent();
}

class SetEditProfileEvent extends EditProfileEvent {
  const SetEditProfileEvent({
    required this.profile,
  });

  final ProfileModelUseCaseParams profile;
}
