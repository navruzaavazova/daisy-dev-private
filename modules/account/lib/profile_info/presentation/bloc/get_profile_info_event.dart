part of 'get_profile_info_bloc.dart';

@immutable
abstract class GetProfileInfoEvent {
  const GetProfileInfoEvent();
}

class SetGetProfileInfoEvent extends GetProfileInfoEvent {
  const SetGetProfileInfoEvent();
}
