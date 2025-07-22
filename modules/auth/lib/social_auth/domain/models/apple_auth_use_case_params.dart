import 'package:common_base/common_base.dart';

class AppleAuthUseCaseParams extends Equatable {
  const AppleAuthUseCaseParams({
    required this.idToken,
    required this.firstName,
  });
  final String idToken;
  final String firstName;

  @override
  List<Object?> get props => [idToken];
}
