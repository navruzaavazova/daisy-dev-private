import 'package:auth/auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'document_current_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class DocumentCurrentResponse extends BaseResponse<DocumentCurrentDto> {
  DocumentCurrentResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory DocumentCurrentResponse.fromJson(Map<String, dynamic> json) =>
      _$DocumentCurrentResponseFromJson(json);
}
