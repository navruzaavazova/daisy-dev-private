import 'package:common_base/common_base.dart';
import 'package:family_relationships/people/domain/model/add_member_params.dart';
import 'package:family_relationships/people/domain/model/relationship_type.dart';
import 'package:family_relationships/people/domain/use_case/add_member_use_case.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'create_person_event.dart';
part 'create_person_state.dart';
part 'create_person_bloc.freezed.dart';

/// Adds a member: creates the person, then a connection of the chosen
/// [RelationshipType]. Both calls run inside [AddMemberUseCase] so the bloc
/// sees a single success/failure.
class CreatePersonBloc
    extends BaseBloc<CreatePersonEvent, CreatePersonState> {
  CreatePersonBloc({required AddMemberUseCase addMemberUseCase})
      : _addMemberUseCase = addMemberUseCase,
        super(const CreatePersonState()) {
    on<SubmitCreatePersonEvent>(_create);
  }

  final AddMemberUseCase _addMemberUseCase;

  Future<void> _create(
    SubmitCreatePersonEvent event,
    Emitter<CreatePersonState> emit,
  ) async {
    emit(state.copyWith(status: Statuses.loading, error: null));

    final result = await _addMemberUseCase(
      AddMemberParams(
        name: event.name,
        type: event.type,
        email: event.email,
        phone: event.phone,
        avatar: event.avatar,
        notes: event.notes,
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(status: Statuses.error, error: f),
      ),
      onSuccess: (id) => emit(
        state.copyWith(status: Statuses.success, createdId: id),
      ),
    );
  }
}
