import 'package:account/account.dart';

extension FaqItemMapper on FaqItemDto {
  FaqItemModel toEntity() {
    return FaqItemModel(
      id: id,
      question: question,
      answer: answer,
      category: category,
    );
  }
}
