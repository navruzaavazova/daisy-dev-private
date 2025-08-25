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
    this.subscription,
    required this.authProviders,
  });

  factory ProfileInfoResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileInfoResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileInfoResponseDtoToJson(this);

  final int id;
  final String email;
  final String firstName;
  final String lastName;
  final ProfileDto profile;
  final SubscriptionDto? subscription;
  final List<String> authProviders;
}

@JsonSerializable(fieldRename: FieldRename.snake)
class ProfileDto {
  const ProfileDto({
    this.profilePicture,
    this.dateOfBirth,
  });

  factory ProfileDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileDtoToJson(this);

  final String? profilePicture;
  final String? dateOfBirth;
}

@JsonSerializable(fieldRename: FieldRename.snake)
class SubscriptionDto {
  const SubscriptionDto({
    this.stripeCustomerId,
    this.stripeSubscriptionId,
    this.status,
    this.currentPeriodEnd,
    this.createdAt,
    this.updatedAt,
  });

  factory SubscriptionDto.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SubscriptionDtoToJson(this);

  final String? stripeCustomerId;
  final String? stripeSubscriptionId;
  final String? status;
  final String? currentPeriodEnd;
  final String? createdAt;
  final String? updatedAt;
}
