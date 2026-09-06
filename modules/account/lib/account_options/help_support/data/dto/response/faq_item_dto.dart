import 'package:freezed_annotation/freezed_annotation.dart';

part 'faq_item_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class FaqItemDto {
  const FaqItemDto({
    required this.id,
    required this.question,
    required this.answer,
    this.category,
  });

  factory FaqItemDto.fromJson(Map<String, dynamic> json) => _$FaqItemDtoFromJson(json);

  final int id;
  final String question;
  final String answer;
  final String? category;
}
