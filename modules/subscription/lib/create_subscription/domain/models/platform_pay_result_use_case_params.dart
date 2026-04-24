import 'package:common_base/common_base.dart';

class PlatformPayResultUseCaseParams extends Equatable {
  const PlatformPayResultUseCaseParams({
    required this.paymentResult,
  });
  final Map<String, dynamic> paymentResult;

  @override
  List<Object?> get props => [paymentResult];
}
