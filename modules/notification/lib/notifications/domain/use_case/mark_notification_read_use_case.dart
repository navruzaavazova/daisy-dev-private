import 'package:common_base/common_base.dart';
import 'package:notification/notification.dart';

class MarkNotificationReadUseCase
    extends UseCase<MarkReadResultModel, NotificationId> {
  const MarkNotificationReadUseCase({
    required NotificationsRepository repository,
  }) : _repository = repository;

  final NotificationsRepository _repository;

  @override
  Future<MarkReadResultModel> makeRequest(NotificationId params) {
    return _repository.markAsRead(id: params);
  }
}
