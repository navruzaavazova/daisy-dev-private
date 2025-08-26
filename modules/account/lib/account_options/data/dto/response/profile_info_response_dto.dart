import 'package:account/account.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'profile_info_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
  explicitToJson: true,
)
class ProfileInfoResponseDto {
  const ProfileInfoResponseDto({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.profile,
    required this.authProviders,
    this.subscription,
  });

  factory ProfileInfoResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileInfoResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileInfoResponseDtoToJson(this);

  final int id;
  final String email;
  final String firstName;
  final String lastName;
  final UserProfileDto profile;
  final SubscriptionDto? subscription;
  final List<String> authProviders;
}
