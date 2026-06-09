import 'package:common_base/common_base.dart';
import 'package:family_relationships/people/domain/model/person_detail.dart';
import 'package:family_relationships/people/domain/use_case/get_person_detail_use_case.dart';
import 'package:network/network.dart';

/// Loads a single person's profile for the Person Detail screen.
class PersonDetailBloc extends BaseBloc<PersonDetailEvent, PersonDetailState> {
  PersonDetailBloc({required GetPersonDetailUseCase getPersonDetailUseCase})
      : _getPersonDetailUseCase = getPersonDetailUseCase,
        super(const PersonDetailState()) {
    on<FetchPersonDetailEvent>(_onFetch);
  }

  final GetPersonDetailUseCase _getPersonDetailUseCase;

  Future<void> _onFetch(
    FetchPersonDetailEvent event,
    Emitter<PersonDetailState> emit,
  ) async {
    emit(state.copyWith(status: Statuses.loading, error: null));

    final result = await _getPersonDetailUseCase(event.personId);

    result.fold(
      onFailure: (f) => emit(state.copyWith(status: Statuses.error, error: f)),
      onSuccess: (person) => emit(state.copyWith(
        status: Statuses.success,
        person: person,
      )),
    );
  }
}

abstract class PersonDetailEvent {
  const PersonDetailEvent();
}

class FetchPersonDetailEvent extends PersonDetailEvent {
  const FetchPersonDetailEvent(this.personId);

  final int personId;
}

class PersonDetailState {
  const PersonDetailState({
    this.status = Statuses.initial,
    this.person,
    this.error,
  });

  final Statuses status;
  final PersonDetail? person;
  final Failure? error;

  bool get isLoading => status.isLoading || status == Statuses.initial;

  PersonDetailState copyWith({
    Statuses? status,
    PersonDetail? person,
    Failure? error,
  }) {
    return PersonDetailState(
      status: status ?? this.status,
      person: person ?? this.person,
      error: error,
    );
  }
}
