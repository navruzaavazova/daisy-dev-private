part of 'help_support_bloc.dart';

@immutable
sealed class HelpSupportEvent {
  const HelpSupportEvent();
}

/// Загрузить FAQ и подставить email из закешированного профиля.
class LoadHelpSupportEvent extends HelpSupportEvent {
  const LoadHelpSupportEvent();
}

class SendSupportRequestEvent extends HelpSupportEvent {
  const SendSupportRequestEvent({
    required this.topic,
    required this.email,
    required this.message,
  });

  final SupportTopic topic;
  final String email;
  final String message;
}

/// Сбросить статус отправки после того, как UI показал результат.
class ResetSupportRequestStatusEvent extends HelpSupportEvent {
  const ResetSupportRequestStatusEvent();
}
