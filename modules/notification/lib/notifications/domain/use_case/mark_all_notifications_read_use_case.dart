import 'package:common_base/common_base.dart';
import 'package:notification/notification.dart';

class MarkAllNotificationsReadUseCase
    extends UseCase<MarkAllReadResultModel, MarkAllReadParams> {
  const MarkAllNotificationsReadUseCase({
    required NotificationsRepository repository,
  }) : _repository = repository;

  final NotificationsRepository _repository;

  @override
  Future<MarkAllReadResultModel> makeRequest(MarkAllReadParams params) {
    return _repository.markAllAsRead(params);
  }
}
