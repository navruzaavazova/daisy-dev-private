import 'package:common_base/common_base.dart';
import 'package:family_relationships/people/domain/model/person_interaction.dart';
import 'package:family_relationships/people/domain/use_case/get_person_interactions_use_case.dart';
import 'package:network/network.dart';

/// Loads a person's recent interactions for the Person Detail timeline.
class PersonInteractionsBloc
    extends BaseBloc<PersonInteractionsEvent, PersonInteractionsState> {
  PersonInteractionsBloc({
    required GetPersonInteractionsUseCase getPersonInteractionsUseCase,
  })  : _getPersonInteractionsUseCase = getPersonInteractionsUseCase,
        super(const PersonInteractionsState()) {
    on<FetchPersonInteractionsEvent>(_onFetch);
  }

  final GetPersonInteractionsUseCase _getPersonInteractionsUseCase;

  Future<void> _onFetch(
    FetchPersonInteractionsEvent event,
    Emitter<PersonInteractionsState> emit,
  ) async {
    emit(state.copyWith(status: Statuses.loading, error: null));

    final result = await _getPersonInteractionsUseCase(event.personId);

    result.fold(
      onFailure: (f) => emit(state.copyWith(status: Statuses.error, error: f)),
      onSuccess: (items) => emit(state.copyWith(
        status: Statuses.success,
        interactions: items,
      )),
    );
  }
}

abstract class PersonInteractionsEvent {
  const PersonInteractionsEvent();
}

class FetchPersonInteractionsEvent extends PersonInteractionsEvent {
  const FetchPersonInteractionsEvent(this.personId);

  final int personId;
}

class PersonInteractionsState {
  const PersonInteractionsState({
    this.status = Statuses.initial,
    this.interactions = const [],
    this.error,
  });

  final Statuses status;
  final List<PersonInteraction> interactions;
  final Failure? error;

  bool get isLoading => status.isLoading || status == Statuses.initial;
  bool get isEmpty => status.isSuccess && interactions.isEmpty;

  PersonInteractionsState copyWith({
    Statuses? status,
    List<PersonInteraction>? interactions,
    Failure? error,
  }) {
    return PersonInteractionsState(
      status: status ?? this.status,
      interactions: interactions ?? this.interactions,
      error: error,
    );
  }
}
