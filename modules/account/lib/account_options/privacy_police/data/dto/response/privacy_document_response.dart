import 'package:account/account.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'privacy_document_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class PrivacyDocumentResponse extends BaseResponse<PrivacyDocumentDto> {
  PrivacyDocumentResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory PrivacyDocumentResponse.fromJson(Map<String, dynamic> json) =>
      _$PrivacyDocumentResponseFromJson(json);
}
