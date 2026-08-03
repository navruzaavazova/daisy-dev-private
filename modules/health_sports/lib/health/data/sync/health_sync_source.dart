import 'package:health_sports/health_sports.dart';

/// Платформенный источник данных для [HealthBackendSyncService].
///
/// Отделён от движка, чтобы Apple Health и Google Fit делили один пайплайн
/// отправки: до этого оба фича-модуля тащили почти дословную копию логики,
/// и они успели разъехаться (Apple-версия вообще была закомментирована).
abstract interface class HealthSyncSource {
  /// Значение поля `source` на бэкенде: `apple_health` / `google_fit`.
  String get source;

  /// Имя для заголовка активности: `Apple Health` / `Google Fit`.
  String get sourceName;

  /// `sub_category` создаваемой активности: 8 — Apple Health, 7 — Google Fit.
  int get subCategory;

  /// Есть ли уже выданный доступ. Системный промпт здесь поднимать нельзя —
  /// фоновый синк не должен выбрасывать пользователю диалог поверх экрана.
  Future<bool> hasPermission();

  Future<List<ActivityHealthRecord>> fetchRecords({
    required DateTime start,
    required DateTime end,
  });
}
