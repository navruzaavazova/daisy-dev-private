import 'package:common_base/common_base.dart';
import 'package:family_relationships/people/domain/model/get_people_params.dart';
import 'package:family_relationships/people/domain/model/person.dart';
import 'package:family_relationships/people/domain/use_case/get_people_use_case.dart';
import 'package:network/network.dart';

/// People directory for the attendee picker: searchable + paginated.
///
/// Defaults to recently-touched people first (`ordering: -updated_at`) so the
/// common "meet someone I just saw" case needs no typing; [SearchPeopleEvent]
/// reaches anyone in the directory.
class PeoplePickerBloc extends BaseBloc<PeoplePickerEvent, PeoplePickerState> {
  PeoplePickerBloc({required GetPeopleUseCase getPeopleUseCase})
      : _getPeopleUseCase = getPeopleUseCase,
        super(const PeoplePickerState()) {
    on<SearchPeopleEvent>(_onSearch);
    on<LoadMorePeopleEvent>(_onLoadMore);
  }

  final GetPeopleUseCase _getPeopleUseCase;

  static const _pageSize = 20;
  static const _ordering = '-updated_at';

  Future<void> _onSearch(
    SearchPeopleEvent event,
    Emitter<PeoplePickerState> emit,
  ) async {
    final query = event.query.trim();
    emit(state.copyWith(
      status: Statuses.loading,
      query: query,
      error: null,
    ));

    final result = await _getPeopleUseCase(
      GetPeopleParams(
        search: query,
        ordering: _ordering,
        page: 1,
        pageSize: _pageSize,
      ),
    );

    result.fold(
      onFailure: (f) => emit(state.copyWith(
        status: Statuses.error,
        error: f,
      )),
      onSuccess: (page) => emit(state.copyWith(
        status: Statuses.success,
        people: page.results,
        hasNext: page.hasNext,
        page: 1,
      )),
    );
  }

  Future<void> _onLoadMore(
    LoadMorePeopleEvent event,
    Emitter<PeoplePickerState> emit,
  ) async {
    if (!state.hasNext || state.isLoadingMore || state.status.isLoading) return;

    emit(state.copyWith(isLoadingMore: true));
    final nextPage = state.page + 1;

    final result = await _getPeopleUseCase(
      GetPeopleParams(
        search: state.query,
        ordering: _ordering,
        page: nextPage,
        pageSize: _pageSize,
      ),
    );

    result.fold(
      onFailure: (_) => emit(state.copyWith(isLoadingMore: false)),
      onSuccess: (page) => emit(state.copyWith(
        people: [...state.people, ...page.results],
        hasNext: page.hasNext,
        page: nextPage,
        isLoadingMore: false,
      )),
    );
  }
}

abstract class PeoplePickerEvent {
  const PeoplePickerEvent();
}

/// (Re)load the first page for [query]. Empty query → recent-first directory.
class SearchPeopleEvent extends PeoplePickerEvent {
  const SearchPeopleEvent([this.query = '']);

  final String query;
}

/// Append the next page for the current query.
class LoadMorePeopleEvent extends PeoplePickerEvent {
  const LoadMorePeopleEvent();
}

class PeoplePickerState {
  const PeoplePickerState({
    this.status = Statuses.initial,
    this.people = const [],
    this.query = '',
    this.page = 1,
    this.hasNext = false,
    this.isLoadingMore = false,
    this.error,
  });

  final Statuses status;
  final List<Person> people;
  final String query;
  final int page;
  final bool hasNext;
  final bool isLoadingMore;
  final Failure? error;

  bool get isInitialLoading => status.isLoading;
  bool get isEmpty => status.isSuccess && people.isEmpty;

  PeoplePickerState copyWith({
    Statuses? status,
    List<Person>? people,
    String? query,
    int? page,
    bool? hasNext,
    bool? isLoadingMore,
    Failure? error,
  }) {
    return PeoplePickerState(
      status: status ?? this.status,
      people: people ?? this.people,
      query: query ?? this.query,
      page: page ?? this.page,
      hasNext: hasNext ?? this.hasNext,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: error,
    );
  }
}
