import 'package:common_base/common_base.dart';
import 'package:notification/notification.dart';

class GetUnreadCountUseCase extends UseCase<int, NoParams> {
  const GetUnreadCountUseCase({
    required NotificationsRepository repository,
  }) : _repository = repository;

  final NotificationsRepository _repository;

  @override
  Future<int> makeRequest(NoParams params) {
    return _repository.getUnreadCount();
  }
}
