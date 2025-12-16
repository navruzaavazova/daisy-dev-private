part of 'google_fit_bloc.dart';

@immutable
abstract class GoogleFitEvent {
  const GoogleFitEvent();
}

class GoogleFitCheckPermission extends GoogleFitEvent {
  const GoogleFitCheckPermission();
}

class GoogleFitRequestPermission extends GoogleFitEvent {
  const GoogleFitRequestPermission();
}

class GoogleFitImport extends GoogleFitEvent {
  const GoogleFitImport();
}

class InitializeGoogleFit extends GoogleFitEvent {
  const InitializeGoogleFit();
}
