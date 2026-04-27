import 'package:account/account.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'log_out_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class LogOutResponse extends BaseResponse<LogOutDto> {
  LogOutResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory LogOutResponse.fromJson(Map<String, dynamic> json) =>
      _$LogOutResponseFromJson(json);
}
