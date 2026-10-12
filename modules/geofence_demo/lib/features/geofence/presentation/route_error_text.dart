import '../domain/geofence_route.dart';
import '../domain/geofence_route_exception.dart';
import 'zone_error_text.dart';

/// UI text for route errors; anything else falls back to [zoneErrorText].
String routeErrorText(Object e) => switch (e) {
  SameZoneRouteException() => 'Начало и конец маршрута должны отличаться',
  DuplicateRouteException() => 'Такой маршрут уже существует',
  RouteZoneNotFoundException() => 'Зона маршрута не найдена',
  RouteLimitReachedException(:final max) => 'Можно создать не больше $max маршрутов',
  InvalidRouteNameException() => 'Название маршрута: до ${RouteRules.maxNameLength} символов',
  RouteNotFoundException() => 'Маршрут не найден',
  _ => zoneErrorText(e),
};
