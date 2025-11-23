part of 'garmin_auth_url_bloc.dart';

@immutable
abstract class GarminAuthUrlEvent {
  const GarminAuthUrlEvent();
}

class SetGarminAuthUrlEvent extends GarminAuthUrlEvent {
  const SetGarminAuthUrlEvent();
}
