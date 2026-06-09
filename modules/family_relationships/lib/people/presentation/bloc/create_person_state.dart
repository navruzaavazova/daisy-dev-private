part of 'create_person_bloc.dart';

@freezed
abstract class CreatePersonState with _$CreatePersonState {
  const factory CreatePersonState({
    @Default(Statuses.initial) Statuses status,
    int? createdId,
    Failure? error,
  }) = _CreatePersonState;

  const CreatePersonState._();

  bool get isSubmitting => status == Statuses.loading;
}
