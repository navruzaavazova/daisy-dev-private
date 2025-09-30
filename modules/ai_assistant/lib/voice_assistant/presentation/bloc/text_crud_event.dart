part of 'text_crud_bloc.dart';

@immutable
abstract class TextCrudEvent {
  const TextCrudEvent();
}

class SetTextCrudEvent extends TextCrudEvent {
  const SetTextCrudEvent({required this.text});
  final String text;
}
