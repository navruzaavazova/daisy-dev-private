import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'privacy_policy_event.dart';
part 'privacy_policy_state.dart';
part 'privacy_policy_bloc.freezed.dart';

class PrivacyPolicyBloc extends BaseBloc<PrivacyPolicyEvent, PrivacyPolicyState> {
  PrivacyPolicyBloc({
    required GetPrivacyDocumentUseCase getPrivacyDocumentUseCase,
  })  : _getPrivacyDocumentUseCase = getPrivacyDocumentUseCase,
        super(PrivacyPolicyState()) {
    on<LoadPrivacyPolicyEvent>(_loadDocument);
  }

  final GetPrivacyDocumentUseCase _getPrivacyDocumentUseCase;

  Future<void> _loadDocument(
    LoadPrivacyPolicyEvent event,
    Emitter<PrivacyPolicyState> emit,
  ) async {
    emit(state.copyWith(loadDocumentStatus: Statuses.loading));

    final result = await _getPrivacyDocumentUseCase(
      const GetPrivacyDocumentParams(
        slug: 'terms-of-service',
        language: 'en',
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          errorMessage: f.message,
          loadDocumentStatus: Statuses.error,
        ),
      ),
      onSuccess: (document) => emit(
        state.copyWith(
          document: document,
          loadDocumentStatus: Statuses.success,
        ),
      ),
    );
  }
}
