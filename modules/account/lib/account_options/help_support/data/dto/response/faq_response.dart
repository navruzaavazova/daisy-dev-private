import 'package:account/account.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'faq_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class FaqResponse extends BaseResponse<List<FaqItemDto>> {
  FaqResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory FaqResponse.fromJson(Map<String, dynamic> json) => _$FaqResponseFromJson(json);
}
