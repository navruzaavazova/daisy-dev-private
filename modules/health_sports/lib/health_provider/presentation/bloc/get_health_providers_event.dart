part of 'get_health_providers_bloc.dart';

@immutable
abstract class GetHealthProvidersEvent {
  const GetHealthProvidersEvent();
}

class SetGetHealthProvidersEvent extends GetHealthProvidersEvent {
  const SetGetHealthProvidersEvent();
}

class PatchHealthProviderEvent extends GetHealthProvidersEvent {
  const PatchHealthProviderEvent({required this.id, required this.isMain, required this.provider});

  final int id;
  final bool isMain;
  final String provider;
}
