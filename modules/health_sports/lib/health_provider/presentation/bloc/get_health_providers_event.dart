part of 'get_health_providers_bloc.dart';

@immutable
abstract class GetHealthProvidersEvent {
  const GetHealthProvidersEvent();
}

class SetGetHealthProvidersEvent extends GetHealthProvidersEvent {
  const SetGetHealthProvidersEvent();
}
