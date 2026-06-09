import 'package:auth/auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'submit_document_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class SubmitDocumentResponse extends BaseResponse<SubmitDocumentDto> {
  SubmitDocumentResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory SubmitDocumentResponse.fromJson(Map<String, dynamic> json) =>
      _$SubmitDocumentResponseFromJson(json);
}
