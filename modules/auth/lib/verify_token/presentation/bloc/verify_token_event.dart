part of 'verify_token_bloc.dart';

@immutable
abstract class VerifyTokenEvent {
  const VerifyTokenEvent();
}

class SetVerifyToken extends VerifyTokenEvent {
  const SetVerifyToken();
}

class ResetVerifyToken extends VerifyTokenEvent {
  const ResetVerifyToken();
}
