import 'package:common_base/common_base.dart';
import 'package:notification/notification.dart';

class GetNotificationsUseCase
    extends UseCase<NotificationsPageModel, NotificationsQueryModel> {
  const GetNotificationsUseCase({
    required NotificationsRepository repository,
  }) : _repository = repository;

  final NotificationsRepository _repository;

  @override
  Future<NotificationsPageModel> makeRequest(NotificationsQueryModel params) {
    return _repository.getNotifications(params);
  }
}
