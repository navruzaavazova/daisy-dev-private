import 'package:common_base/common_base.dart';

class SendOtpUseCaseParams extends Equatable {
  const SendOtpUseCaseParams({
    required this.email,
  });

  final String email;

  @override
  List<Object?> get props => [
        email,
      ];
}
