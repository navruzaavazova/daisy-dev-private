import 'package:account/account.dart';
import 'package:common_base/common_base.dart';

class SendSupportRequestParams extends Equatable {
  const SendSupportRequestParams({
    required this.topic,
    required this.email,
    required this.message,
  });

  final SupportTopic topic;
  final String email;
  final String message;

  @override
  List<Object?> get props => [topic, email, message];
}
