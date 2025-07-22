import 'package:common_base/common_base.dart';

class GoogleAuthUseCaseParams extends Equatable {
  const GoogleAuthUseCaseParams({required this.idToken});
  final String idToken;

  @override
  List<Object?> get props => [idToken];
}
