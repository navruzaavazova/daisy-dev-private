import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_info_event.dart';
part 'profile_info_state.dart';

class ProfileInfoBloc extends BaseBloc<ProfileInfoEvent, ProfileInfoState> {
  ProfileInfoBloc() : super(ProfileInfoInitial());

  @override
  Stream<ProfileInfoState> mapEventToState(
    ProfileInfoEvent event,
  ) async* {
    // TODO: implement mapEventToState
  }
}
