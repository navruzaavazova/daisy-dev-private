part of 'privacy_policy_bloc.dart';

@immutable
sealed class PrivacyPolicyEvent {
  const PrivacyPolicyEvent();
}

class LoadPrivacyPolicyEvent extends PrivacyPolicyEvent {
  const LoadPrivacyPolicyEvent({
    required this.slug,
    required this.language,
  });

  final String slug;
  final String language;
}
